Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004600;
	b=2ZppOGqabtLyotAKc1bCM7laxEfgBTsEQUdYX7MIzXNfb5Qi+cJtP7y5V9VshQC5mD26
	 Hwuiv2beULiDupPwUYA1PY3DCOdJySkmOxnWvNiWyFG/r8Q/fDflWd30vzsOcgM4p1cVF
	 YWgWKBF7TlVEFVCyPzDsaSGU4XlQWP/NLn4SMSGPjV5Tr4HAvlffhQ+DLFxdHoReFFjj5
	 RlrcR0+l0fshFkfvadsxX0Q9Ea94mLWMo2OUE79WSY5eZtqXcaO3V4kFwBjq4hDrOMhim
	 fyesbX4o0AvcqzhdGRjPc8Z+yaGrv9plzJi5P33TcQB6hb97R5iMVQzPtz8WzaKM4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kiKTVfvBnD5hFqhTdIhI7164b4Ch+X/Wp8JIqFH1YD0=;
	b=1/zLPw2p2Br8ibDb9DjZspEleyxtsUc70skE2ItEI3NH4iRxNvChoviSaMGAEwctWIt1
	 NUMKgW0oPUBe4b7+drmXQeSG0vJN4G5SOjDTjqfbIs5GB/W+p9Fcji1yhOvcc2G9Jy6HF
	 fOsHjDQe12p/64MiKDOgj/IJqPw3bAwpLxuA72wBfkQumgPuA2Gxhvfzj/oxeRGV4Vudu
	 wofVpq/Fh1XYTIskpBnw1oDObU/BRNJhb1hifNm1Btu3X/KkV7gbSb+/F9BbXtZCM7Ng0
	 iCvjB/VJWnunCWCYlmBCinPAlMxBBImD9s8aJ15zNXPeXXkHYPpHOrujIj0CYXSOOOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPNuFaua;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4WreQrB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51331606A689
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51331606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPNuFaua;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j4WreQrB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41nVC1116807
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kiKTVfvBnD5hFqhTdIhI7164b4Ch+X/Wp8JIqFH1YD0=; b=WPNuFauaEjMn+aDl
	0nzayleb589bMzTjQLlziD5OarDOBgee6OF/U2iyICJ/rDy8e0cPMAtBp1kWT4SJ
	kq0rt/VNmanHLH4xp1WGaHdt5tQ+QM2PiPvdhVXyiX3uqH3XQb4F6SPwRFMtJThc
	4x64V6MJMUsvt88S/SsJ+M3b4eylwy4sON0hRb7sAX4W4MWzrHJdJV80lKKBMMns
	oNFhRmTVWiIUAJ3KwG8SbfYBY27XWFu2dliOgK7kjSD8UtxOZKxypcD2HdJFcbYq
	cGScLdYHNmM6Js+5Dd9fxM0Vz/DIpu9oYHx3aqA7nI5mMugdNwPPh5SLiWSYqUeK
	T5mVvQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb2pkg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:43:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa7b42477so2426241eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 21:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798004598; x=1798609398; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kiKTVfvBnD5hFqhTdIhI7164b4Ch+X/Wp8JIqFH1YD0=;
        b=j4WreQrBeGWXopWjQog868P2ypmZDm48UjPPjbYYEs0pCFuLUqgu50yrjzeDCv4iUE
         W2oY2BTN0Lp1p+n/gCEKoe2Ot4wyu1SAItn98dgB7lKbMl13N+TfH0NatdeZDQLOYL81
         YrEDzmXVn1iJqF/O9x2RSpT3JU2pRYSNl9aBQn3VGhPdhMl8sT8JU9T4Vt2C+7D8VHPK
         LhwBm8yfim95froKpQ74obmcl3j/tEQXdMQtce3d5JbdzGeURX9SQUmWKC+nntbL3JiH
         cC/ymMZKAujR3GmNPJtz8exUPLg7pDnnIj25aqWwtUpNkZ1vefqfZB9df9zIjD1ywCPO
         crLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004598; x=1798609398;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kiKTVfvBnD5hFqhTdIhI7164b4Ch+X/Wp8JIqFH1YD0=;
        b=LQ1rD3zfMIDfXSvPI/vNDMvf0FM+vby/FMcJKG3YGpAK/TZrZnBaB669OgnqpKOmQF
         yUqUYsskZmuQcCvuZ6TjSeyTpjkwpQNvlWHN8hsu3kOLCa7wwAaT0csPB4qOB3/Fmrmg
         AenpmhK8HZT0eGcS1TebPNDrv2XV928Io1gmnL6zFwUnLMI1ctcRpkciawMrP0XnOF2e
         wXifgf/SXLrlvM6IS1Jy1PCq9sE6v2bVIvNuwjhZBuSDUUuqhe5XoW/tvA2Of6kye2m3
         2mRMzjL0nGjuRTKZEdsmNZJkeKOjtXUbkurtg/QEUinSjCvQ5uZronHpFUwlaut3Oef1
         CeCw==
X-Gm-Message-State: AB4q+uGQZmhuk+UhacseuqBF79T8lCc+woWmSfrMl4xugik9+Jsrb4N4
	6lgtzM3fFYvShrXHedbCB9TBXJdmweNGRLASXx7tT77LXrRKQYkcwcoMBirQHoJUePwK9TNGVaH
	6+uaa2w7dC+S9casDfqnR0I3cccRULSvaYLHm32GALpSejyQSxHfB9BCczQcl5JMW0BE5
X-Gm-Gg: AZFdTZcd1C5JKJXpHjjK1hHZJTjkeLWXnSarhn65WbZEsGPQQbh4u/uNmK6s4SdjQny
	0wOGHXiNa6mnmEuwOnqEACDq8UgPomqKcDXkKkqE4ueaLzSeRhKrs9GeRBSxlitcSO4FRNSoTWz
	a42XN7Gcz23ZtUhy62tYe1uV6nWgwpt38d4EYcFV28Rmo1r5C/IMPfFJv7Bik4jCHsdx9dET573
	UcV55CsJ0P3Xkw7+oi6RQqUMeL7nwYSSKm4aIkTTixyC10s1/vRukYcVNPRdij5MwThBQhsvjIP
	VuOFQNrbNXBhI8QvLbk5bxZ1CM/0/flPTvUfiLtnE/3eMR+qwhB68eKwkLGJCzv/ktMGDzmsxKs
	lV7LsYLigoma78ml2NQcccKvJf+4/LK48RmfQdz2bCTLbPF68qdMD5dSwFxm9o9+GqVHPnW1gsO
	Ps6NhXiTE+jO8BKql755g=
X-Received: by 2002:a05:7301:5f09:b0:38a:5af9:a948 with SMTP id 5a478bee46e88-38b27896f82mr5291452eec.10.1798004598259;
        Tue, 22 Dec 2026 21:43:18 -0800 (PST)
X-Received: by 2002:a05:7301:5f09:b0:38a:5af9:a948 with SMTP id 5a478bee46e88-38b27896f82mr5291417eec.10.1798004597716;
        Tue, 22 Dec 2026 21:43:17 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm39193983eec.1.2026.12.22.21.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:43:17 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 11:12:51 +0530
Subject: [PATCH 06/22] arm64: dts: qcom: sm8350: Add interconnect paths for
 PCIe controllers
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
Message-Id: <20261223-qcom_pcie_opp-v1-6-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
In-Reply-To: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, mani@kernel.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798004571; l=1715;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=tKj7Va9asatafWIJS5Am67Kov/LKFTYfZmneJa7yDKI=;
 b=rRRCq/8iVmF67Bj+lQtSSRx0tBW9sXj+G1R9qWzDe+nA7qJC0bNux+t5Wycpj3Ecg/PMSPPKm
 8orKY9kd4PfAsNpg1LmMagzG5X/CuQh5ijN7jYuMgTwCFk/hoGdAxKq
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 3tpfQlQ7fpSMSi-tfNQpM6TVxAQ8bW6s
X-Proofpoint-ORIG-GUID: 3tpfQlQ7fpSMSi-tfNQpM6TVxAQ8bW6s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX36AFDpgEx7CQ
 lfMP5ykW8cvWCMcYFgsiNf3FBdiZbL2KX+PlhhWytDKZpXoPW5V4Clt7YcvnDBRDWoRg07XbFqF
 hHkIWkVoz4IMnZcspOWEaDk0fg/AfWs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyMCBTYWx0ZWRfX759IzfLJ/TAm
 OkVMJ0NNFEua7duXybReqlU2UXVjWx+TT2bFeuDif/39I3pDzOfUMbIGVAjmSRGwHQnDlqeQkCL
 algnfxe/S0O/f8ebMsKjqfnsNy+j3btNyen1iCtTlQvzIm2z/2H2itFcF3uNSn+K0xPGAGkauxa
 s9KTYff5NCwzGOjuuLySPed5njexkqKjf3Tfe0Lch2wSuXoZ0vsDA76daa8Ok7veDHMJ8zGRUKW
 YPOO5tioaB7eCzeg5D1zAI3Ohcbd1kQm4wNSpJvzA1Brhbgp1AQimGQpZQEMFsUFaDF3sQWvWVq
 7jNUPIkb8dsb+/GyTKsmODrCJ+vd5a6sIoAtgpZvKZKLvkh+bzcuShyQY6ls18SLJ5DklJsLTwG
 3eNU4fX3e1/JHS8HcrJNMZdj7fAJd6jCLcntaQILYMNmMdiRTarmWFrrGLiS861bLo+3NStbMtC
 PTDEJtW2YZgqhO+P+BA==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b5f77 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=_k9ig2nQFDp-gxZIyLcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230020

Add the pcie-mem and cpu-pcie interconnect paths for the PCIe
controllers on SM8350 to describe the bandwidth paths between the
controllers, memory and the CPU.

These paths allow the PCIe driver to vote for interconnect bandwidth
based on the negotiated link speed and width.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 55b32050ce9c..73b6b8d2d8ee 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -1581,6 +1581,13 @@ pcie0: pcie@1c00000 {
 			iommu-map = <0x0   &apps_smmu 0x1c00 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c01 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE_0 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_PCIE_0_CFG QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_0_BCR>;
 			reset-names = "pci";
 
@@ -1689,6 +1696,13 @@ pcie1: pcie@1c08000 {
 			iommu-map = <0x0   &apps_smmu 0x1c80 0x0 0x1>,
 				    <0x100 &apps_smmu 0x1c81 0x0 0x1>;
 
+			interconnects = <&aggre2_noc MASTER_PCIE_1 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_PCIE_1_CFG QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "pcie-mem",
+					     "cpu-pcie";
+
 			resets = <&gcc GCC_PCIE_1_BCR>;
 			reset-names = "pci";
 

-- 
2.34.1

