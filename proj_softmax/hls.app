<AutoPilot:project xmlns:AutoPilot="com.autoesl.autopilot.project" top="softmax" name="proj_softmax" ideType="classic" projectType="C/C++">
    <Simulation argv="">
        <SimFlow name="csim" setup="false" optimizeCompile="false" clean="false" ldflags="" mflags=""/>
    </Simulation>
    <files>
        <file name="src/kernel.cpp" sc="0" tb="false" cflags="" csimflags="" blackbox="false"/>
        <file name="../../src/kernel_tb.cpp" sc="0" tb="1" cflags="-Wno-unknown-pragmas" csimflags="" blackbox="false"/>
        <file name="../../src/tb_kernel.cpp" sc="0" tb="1" cflags="-Wno-unknown-pragmas" csimflags="" blackbox="false"/>
    </files>
    <solutions>
        <solution name="solution1" status=""/>
    </solutions>
</AutoPilot:project>

