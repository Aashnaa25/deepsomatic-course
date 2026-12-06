process sayHello {
    output:
    stdout

    script:
    """
    echo 'Hello from station one!'
    """
}

workflow {
    sayHello | view
}
