/*
 * Do something in python: generate 10 random numbers
 */

process SOME_PYTHON_PROCESS {
    tag "$input_file"
    label 'process_low'
    publishDir params.outdir, mode:'copy'

    conda "conda-forge::python=3.9.5"
    container "${ workflow.containerEngine == 'singularity' && !task.ext.singularity_pull_docker_container ?
        'https://depot.galaxyproject.org/singularity/python:3.9.5' :
        'quay.io/biocontainers/python:3.9.5' }"

    input:
    path input_file

    output:
    path "*_processed.txt", emit: processed_data
    path "versions.yml"   , emit: versions

    script:
    """
    #python ${projectDir}/bin/something_in_python.py ${input_file}
    #python something_in_python.py ${input_file}
    #python ${moduleDir}/../../../bin/something_in_python.py ${input_file}
    #python ${projectDir}/bin/something_in_python.py ${input_file}
    chmod +x /usr/local/bin/something_in_python.py
    /usr/local/bin/something_in_python.py  ${input_file} \\


    cat <<-END_VERSIONS > versions.yml
    "${task.process}":
        python: \$(python --version | sed 's/Python //g')
    END_VERSIONS
    """
}


