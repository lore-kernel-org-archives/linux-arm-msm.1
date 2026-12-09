Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841511;
	b=nClci959ftkgDmCARGzLqq9ptfFwLVbyy2TAQlRz+pspPjl3Pl5shaxZzlOlQREoWh4T
	 iNDolLw/+Yt7IuZfEQhnR8cOiS/5JNrrxDm7acoaXPna/Az50YRCdmrfqXYfkxrZ5SVh2
	 MW/JXxBNo/8ORgTLez2DUXf4BpPxTYojVN4Xv6qjZY/KX3CJV9XVEATKFi65QxwcJkovl
	 mCDghmpHMuw4+R6O04mcM7df5bJrxMce60nZZwOrkQyzUn5FO24nVa/O+Reyt0u+RfyUc
	 haAlLlGswX+Q/KeJCx5Dr6xZ6NCcIFbpcpdj4VypZ0MKTngVRRklxuzzxpV3tcYihWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pdst3+z1x+DG8P6CtT1ZoWum+L/c6RM7fznT7/MKlso=;
	b=fVk3IUnRXc/X/kglkzHDWt9WnH5IhDOG3PKl+PUQGMYDMAclnYR5Q6TqyAXPHdziOcTb
	 cS/kMKTV0PKxMjq6PMi8QP0Wb0ocNWjdvc1jrLgcNJ0w/ujqmvNiddSoy8XCRlTO97iMP
	 bgXtKta5JwU9sPtXuIom9RnLQh7dKxI86bkKUvDWPre/kgiQ8silN7jAU0FYJKGD3zpOn
	 mb1XRS1QWz4bsS1CF8l0SdsKV7+u6I4c947JE5qmLXAXg0o7UArmBgbaFbZ8Kn8KLi4qT
	 Bt7jymq30Jigzfp8K+PQ7igK2x/qTUIxg4GQJSlLMI82kcIaFO5ZulrJVQs8VdpOb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bDXc/Nz4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGRWynqK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77CB606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 18:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDXc/Nz4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGRWynqK
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FnTYa715016
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 18:38:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pdst3+z1x+DG8P6CtT1ZoW
	um+L/c6RM7fznT7/MKlso=; b=bDXc/Nz4Xmb3h3OR1QVSBjQ1T+Ilc/hZRHMnpi
	XzHYcOtkYRxezZHMA94tnMtr6gmsWb5uODx6ntPAgetnDyhA6hrPtO0MwXFp2edh
	yXowSi3sN32uK33gC49gnsAcaPqdhF36TeC+Bcq/1ExxAZGpi+0cydKVw3CSznJH
	TsmpTEPhfEvZxd35XQ0jcIwNjxUBs7odJB7kwjK0Lx+AQnvg8qu5kcV/eijwd5mW
	cS8MZ8X1JYWOThEGFgBsY8ciUJ9dZYa0Dk9U9jTkXUf1RydmoiNwmEjThgyINzlf
	eGxnong+ZUjHBQDHCyAYSKr4CNZ9YonRyoW6nW5MJWYCHhKA==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a3jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:38:29 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862c4207de6so1340342a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841509; x=1797446309; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pdst3+z1x+DG8P6CtT1ZoWum+L/c6RM7fznT7/MKlso=;
        b=aGRWynqK/UvN51s9Fazrphg4eLogGgRcOEgock3jBv1sS0m7PKR9HBh7jVusaG4XIQ
         lDzrenBdYaEsZiZkyEVhEpPLGGTxxdR0TPOspn/8y9KgxY3M7nD/sichSpws57CjSbKS
         Ixj2J9VkLW6L4gQNU6E898Q6MD4KqOsZfqeZfA/8ekx3hojPXP07efgRzbrZynqdJZUd
         t3Tdj/wd1TNvbpd6ZCg2qoYNoNr/zTOrAK6/obGgMITysFvvBQ7UOChNnA2wx52WDcoo
         WQgIyu+/8/gEN8jr83u2so4Jpk9AJqTt/5TycO9uo8cwa8QakJfg8BvlO523XzxCyVSc
         Tj6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841509; x=1797446309;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pdst3+z1x+DG8P6CtT1ZoWum+L/c6RM7fznT7/MKlso=;
        b=ucDPo8s8FlSZp5kMhSStLZmCj0/ZmJlp42gO6PTd8z39+4VqDhj/o4xGIiH108Usi1
         K+nAMOEYQZcm5WTORXmR9PYZgAPOhnNL+oFejwA2hiP6wHHKYQIJPXWT7XEkSiJtLLHQ
         4/cTm356Y6yg+Knh6nHUqtCfUVORaFVzkv2gIqLhdeto16EvfgAGuQEg3ec/IJPVQ1Jw
         p7WoSBAk2/znfOytFxWy2vTKCgnOogVXwiYuayPpjTxboJ5rheZgYt6aDHnvfOvpP1Ne
         3hgjTvTmeCJ1DSLkU1e/gDKPjaFK0+NQ6oJy+FnFmSDWW5javlHjwoo60iE9l5cy8lV3
         +rHA==
X-Gm-Message-State: APuU4Z+T/8fiVACYWoHgBSYdOpVGx7TH6jA/MAlulAfxPOuKgSQcI2HI
	x8RZYSLAoM+KGEW/15C/XbfFWAP5nVMneFNiIN0vCskEhemqXBAJ8bu9F8Y891kCA2x2KXg0yqQ
	SZmEMA4c9scuMUNqRKkOyqMp4b4uMr00/nJ/kNzzPn8bxprY9hlJsZnf97wRRuvPfV9CEukjz8q
	kA
X-Gm-Gg: AZFdTZfYgAdLszTDUxhDVvYiSIvdHJd2CLyrVkxsEYuwnhEfIKbVmRdEulHOzw8BKuq
	CiSkrHmIsDvPVKuJURJNnoDziFeDHv9oLvV1meFGr0PEUWwLGwqdMULYQmGvzil648rXpZ9gOoH
	HXO3vtuETPxuSyxPkVc9hAeQJOULHyEFY8VYKzjVUqDau5F53gGTAnBRjj3DfzFy9KZNtCPFp7s
	YR4oKA4XlBkbr4PldDYzj+jF0YdZwAuHOTqQA6/Ox3EsJj7SU6DP0uSqA3jm1YFwuU7bEVSoWbw
	FuHWShiTfQMDcSSys9nJxA8BcIsX6uxJkF24vo+rV6VTS8Qj+N+hw5OeokrETXm7iK2MZBaqAix
	X3JZs3FFFLNHzaK8ZSREgYiShtlqkPEn4TntlR/EhTAaH03yOoe8ZoNDaX/sA25JtejjgNQ==
X-Received: by 2002:a05:6830:2b23:b0:863:43a6:244c with SMTP id 46e09a7af769-8643c3a5db1mr2955503a34.6.1796841509043;
        Wed, 09 Dec 2026 10:38:29 -0800 (PST)
X-Received: by 2002:a05:6830:2b23:b0:863:43a6:244c with SMTP id 46e09a7af769-8643c3a5db1mr2955473a34.6.1796841508579;
        Wed, 09 Dec 2026 10:38:28 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9987f6sm3123701a34.25.2026.12.09.10.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:38:28 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:38:26 -0600
Subject: [PATCH] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display
 panel"
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnBdoI2zUVxk7tBpdxsykURHEd
 183j9/h/3cwzsIGTbVD5lVMPlrgLxW0z6gDo3TFQI6unlzAUcxEB5yi8huTaFdk6Gq6xTpyIB+
 gxFPmXrb/+P44bUt6cTv/bnAcX68Nmch6AAAA
X-Change-ID: 20261209-missing-panel-bindings-0327a3ae9219
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3568;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=7BxHtEDF9Jptoypg1J0xqXPgr8ZeLnClVR1CKaISGqw=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrGaAjTq2vABc2RPqv/fabfBAkp4HFqN1Ug4hHj
 zUHX/dbmWCJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxmgIxUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcWfRA//WwvMWgUu/F8bHg9p57zzNCG5wJtm0Mw+cd+cohG
 UrsYPEZFlGP9Zq5JKVluFyEKH8fmZG9rrM4bMSlcydZNrcVr42Q/cqXMMeOXouCFsljoN5WqEyR
 HnoLAkVgKIP22WYESP2Mq1RK/fFbTBOt96Bv3+kRMxHkthuZXq5nlx+zgcwGdkefD6TuBegYCWC
 xo+zSx990M8IEdW3hVIXMw6rewPTUSGLlRh9b4wJ1r95eYJ1OR2TAc+MKNsiMhPeFvVTsrBGJJB
 hMC+cef3ZCW81HPFLGjp+Kxh5WybpmPOaI/jW43ssOM+O06Ef1wvFSf4/4I/5zKyKLFT3wxq2DO
 t98XBJsXHwwnCT3kFUqUil+1XT7o+3XVDm8gAMCvBxE242cU24HxigB0KKtAHSo80VAd09uj8Xi
 lY9JBhXDx/hN6tTnWPgH2NQTzjpgz+KLRdek7Of+kYZlQ00cmoT/jk7m7r7PABXoIFn4StHL1NE
 3NRoRbuuOyId3ghziz4vsDSceJcWnENWfSkfRrsJwepgdS3A5fTJX8GRJ7KvOb5Si4HMqoQflJa
 LxxDt6+LcLurAxEqVB8cH6fkPQ62QTpKFTZOpFZMxdiKCak8sKxWaQzPtIkbpQd8ER2uojj61S/
 HD2weoQWqzPuvXktu8rMZs65qJvvxv+ME+wfN0HF0W0s=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-GUID: AQSWzVBKOXzfbNj6_MHpiP79vOecxIr9
X-Proofpoint-ORIG-GUID: AQSWzVBKOXzfbNj6_MHpiP79vOecxIr9
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a026 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=jTQirFPSgQjt82Jl1PkA:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX1cYQiRiruOMw
 Yz8YfPFBVqefxKCXVh6p3h6kHtOMvN0QjnLH/3ZPF5mjRiqnAhZ4W48yBES5funffKPUTdxYmx2
 Wk/DmlY4mcNNYjjGqEveKPXI7m1KTQY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfXwcRPPliBxzqo
 3ho37+qnHf3AZsjZqPlrrLTVxmKmGo5bfubrqBAFOkBuweI+gbHOurz69J1KgctjDIprsnmLzZl
 f1fFNTFhXJ/pytUnFk9UzxpgQZHxu1ZgfaU0MAKwS2/E7kcIwb9dg0gWsJAQo9N4JnfAyarF7Z7
 R7FmkG0X6Z7bf4eDlqAflAcLAhsZF9iodc9eHseRSk/IJY+BYXR5gpjuMERfv+gW0MvOX4SSt1T
 RGQxcsDPsUUDegirFqE9pKn01VvUjMtwMnWV4SAdB52jdf3Dg8oAueDTpofKt1sdXiWSInfrxcs
 E/bV0L8SfPw7E09eHJ1igmwNfFYKKXZBJ81L61MNXjdfdKuzkDR37hP1AOGraUVmAURAEO1mpXq
 /+qgloozUp65DMCGCh8HmaWxPJmQwSSmduPU/LA6KJfl97u/A/WgSl6mXHYEgC6uh2fqUw4mRLl
 bV8POSwBCW0IpKaa3BA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

Commit 'c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display
panel")' enabled the display subsystem and declared a panel for the LG
G7 ThinQ. But DeviceTree binding and driver never made it in, so this
commit has been a source of validation warnings, while not providing any
display.

This reverts commit c6c66aa3ef33dc3076c6dac64003b29bd9515b58.

Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi | 12 ++---
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts  | 67 +-------------------------
 2 files changed, 6 insertions(+), 73 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi
index e868cf44956b..2bbea79c1431 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-lg-common.dtsi
@@ -451,6 +451,10 @@ &cdsp_pas {
 	status = "okay";
 };
 
+&dispcc {
+	status = "disabled";
+};
+
 &gcc {
 	protected-clocks = <GCC_QSPI_CORE_CLK>,
 			   <GCC_QSPI_CORE_CLK_SRC>,
@@ -560,14 +564,6 @@ &pmi8998_vbus {
 	status = "okay";
 };
 
-&pmi8998_wled {
-	qcom,current-limit-microamp = <20000>;
-	qcom,ovp-millivolt = <29600>;
-	qcom,switching-freq = <800>;
-	qcom,cabc;
-	status = "okay";
-};
-
 &qupv3_id_0 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts b/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts
index c1c389578f4f..a47de99f8e56 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts
@@ -21,6 +21,8 @@ framebuffer {
 			height = <3120>;
 			stride = <(1440 * 4)>;
 			format = "a8r8g8b8";
+			lab-supply = <&lab>;
+			ibb-supply = <&ibb>;
 		};
 	};
 
@@ -69,50 +71,6 @@ &ipa {
 	firmware-name = "qcom/sdm845/LG/judyln/ipa_fws.mbn";
 };
 
-&mdss {
-	status = "okay";
-};
-
-&mdss_dsi0 {
-	vdda-supply = <&vdda_mipi_dsi0_1p2>;
-
-	status = "okay";
-
-	display_panel: panel@0 {
-		reg = <0>;
-		compatible = "lg,sw49410-lh609qh1", "lg,sw49410";
-
-		backlight = <&pmi8998_wled>;
-		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
-		width-mm = <65>;
-		height-mm = <140>;
-
-		vsp-supply = <&lab>;
-		vsn-supply = <&ibb>;
-
-		pinctrl-0 = <&sde_dsi_active &sde_te_active_sleep>;
-		pinctrl-1 = <&sde_dsi_sleep &sde_te_active_sleep>;
-		pinctrl-names = "default", "sleep";
-
-		port {
-			panel_in: endpoint {
-				remote-endpoint = <&mdss_dsi0_out>;
-			};
-		};
-	};
-};
-
-&mdss_dsi0_phy {
-	vdds-supply = <&vdda_mipi_dsi0_pll>;
-
-	status = "okay";
-};
-
-&mdss_dsi0_out {
-	data-lanes = <0 1 2 3>;
-	remote-endpoint = <&panel_in>;
-};
-
 &ibb {
 	regulator-min-microvolt = <5500000>;
 	regulator-max-microvolt = <5500000>;
@@ -155,27 +113,6 @@ thinq_key_default: thinq-key-default-state {
 		drive-strength = <2>;
 		bias-pull-up;
 	};
-
-	sde_dsi_active: sde-dsi-active-state {
-		pins = "gpio6";
-		function = "gpio";
-		drive-strength = <8>;
-		bias-disable;
-	};
-
-	sde_dsi_sleep: sde-dsi-sleep-state {
-		pins = "gpio6";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-pull-down;
-	};
-
-	sde_te_active_sleep: sde-te-active-sleep-state {
-		pins = "gpio10";
-		function = "mdp_vsync";
-		drive-strength = <2>;
-		bias-pull-down;
-	};
 };
 
 &venus {

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-missing-panel-bindings-0327a3ae9219

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

