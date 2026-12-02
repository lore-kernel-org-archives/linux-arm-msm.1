Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226955;
	b=hfXuq57AV0Iil5hatvXPfIpiNIh/2+TFLhpl88E1mU1sTFvgcoVZrwMsNpb9m4z1eVVq
	 oeuwQ/BWdorhjdnqU95oOrhHwKqdwhMpPg7dZYGxbj2yxhPE5FrZWXi8aUc62DFIDoUVe
	 nVY4eXdQuiPEsYMfE4NNVk443VZxLkkze3FqLC6If3bnItTDodJas4Je3cHYfUAUGWCrK
	 jdAMfZgpwazFsyYxY9Qo7/aSIC3jjPSj78Im8cl52wxx/BvV2wURH/I9WWLES6mxZn6/I
	 2lHu1b3CXdJsaNyCnhvfyaURDrvOOuBXFdIDSxC6la2tZLqPo+V2U+69ZxmtI5JTPTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=;
	b=taBK0JYmMFI+JpuJIKGR3wjufCmSsO54BKESiVnb3g90ms7t3ysW46C58J6lQcrsYhim
	 pP5uXN+k1M2J76BKX1dtv6j7mn9xlcSQ4BD4lQo5tNZPJpVzzn787is2GuOrLGvhFz+LB
	 GR/rl4QfToSJEasbVGkW5RQYyBmepCqblmGe7rFoPUSEv1zSCqyjjsFkSUD5ZdeoaYUNK
	 NtvPZFO9/brG5ez7eZsyarhQk1SnJ5nqr3DAt89jf0KForzCv+OT1qY5IKc8b0iNCbL8b
	 QvEftdo02rGXq6Ii9y/QqkEy703crR7FK8Khzk+4rDRaQW8WCwAxl7WLtRGycpHZ3fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHXpNOcK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1oq5kWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F54606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHXpNOcK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1oq5kWh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2FAXUO1807702
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:55:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=; b=YHXpNOcKuy1OMHzA
	exDddPpox3beXeLIk28R2w0PGgHFFnvJurU4nSzVNtRGmKtjiX1TT1gZmIHYqaBT
	oqO8D7o+YGTV24st0nYZDFzsH1GXkFE8HUAJf+4y5XIZDLspb0c9FYdZDx6hZn1b
	haBAW7Lr/+c8tL8Swmf33AZAeuvC9xgwfbVJ1dQDFm1KMAPh3s+QFYzCttnbDbDD
	bOm5s8cWQWJ4RXen0O03HahLM3GftYvbYycB9nnPT0ImixgWOOgS+5O2SVop0Un3
	piLODGkVYoFOtyJFJ2wE9QfQhWMi6Pb9kSDx7AWiIUyTOWYY5vs6ogUHVJ/7q0yG
	9lCIEQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr706dh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:55:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so14967065eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226953; x=1796831753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=;
        b=c1oq5kWhg2J6nbcy08TeHHcQpNOPdLitp0RlG61XuOeW36yKGyHYRx/XvjsFFDcd1t
         cUEZCsQvrYZ82grnaA3ynoQPFmdkILsj8/GMuHmSlNLAamGvQahC49avw99qFy43v0vg
         HaAaYuirT2cf3QxgMtR2cYOVUj/S3pmM28YLD5skplV0r520ySxIzpw+BG71WF8weBaU
         nDt+lwnrZC0D1At26TylnxkYOiec+aiKHUezZil8VVjL2PllYHX+Te5cL/oEZstkypHE
         kX/53Y8HkPPwLfYW7vWQ8KKzCDaODs6KWQnCgoFjn/266S0lfEv9zFDAr3ug7pxvuD7c
         ct7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226953; x=1796831753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lsO3fdumaTxRj6lwUW5GNXACq/NraSXQVBOdKLNQ+t8=;
        b=hmpBfYuuHQlnxcEDdstNYi+b3ea4/qIJtU4802qIs+v4NV6j8G8oT1srI3aGHSJE1b
         nfx+AHGjrui11HrEced6+58IeBWWOZj13hBZVlvXDmum3g+uXeA4uOpK6R6IEkHhqgeG
         iSxJkDjatHfNRr8C3lvFncvUvdwGnl0GBgjXNybKY42Upg1rAUdZKBs8C7mpUDAx5V3l
         YwGlc49wq1mOaygPxXreSLzTm+T/kCtAtiSHIfX7u9AqxBfiUfvBTB2yyRDR+EowNRT7
         EhVVocQt7WW6YK9yKqKhUO0nWBqYa6skxPAwmdje/edlyHiRdEUg6wRD+T03XpAMn+LV
         qCng==
X-Forwarded-Encrypted: i=1; AL+hErFgpj0B2zAuU/FE2MSWtr6wvWMl1ABzV7PDejzPD87/5hW882Kr+iX6xfIYzZ9Qr9+BneayopOAyuqK252O@vger.kernel.org
X-Gm-Message-State: APuU4Z/or4eYNTRFbyJgyfAbmXAz+gZRpSm+11f0JA3xw8EPPdL+0d8g
	6JHRU9dpOfX3oY6z0xPGI3KRkptyU/801GD1mDd3SZ3134uBgi2rZPtqDFqRs5zuaq2whCC+R51
	N0VSnnWynxsuAVYgBPKjeJW0v+U+oBhoK87RABX8L4nGY5HE3m3UX8q/tsyRkZ1+MumSX
X-Gm-Gg: AZFdTZdOAl01wF6zGJ3v8/EQshoOzveBupacNgKhAmiB5AfCuspgRARDRRn6l7Bqza1
	e46fQhzCKW8SXyGvWrbjnBGxEqyMamyPhSpKcr+Z88PsWFTtpWpnQNCthv2KLTyjMadJt1kNhFA
	/7HHFv/Og5En3LRzRE1F2TZRdBFjLzDvuXJSN3GdDsjrxa32dPIjhF6y8BDk7LLLbEydQ6QJZaq
	7OvArhGFsobQW2JlbKwkGk5uR+nAkaekzccB+KY956JfEJmq7jl33nkp0cI6kKGKSzCtCNtXcEQ
	J+3n3WoHfU3QiCXZKBA265wAYIFmPb3oU+cDZWYWpBQjZePwOyoFgaPzfGRF+8oFEZ9B70a7UmI
	fxlkhJ/J5S7RQp15FfBMfQI8gy4lSIEDT78TfL8sYfkV7L1S5AyLb9+FeFjMadXgJEF7K0wUZ64
	4jzE/9
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42224993eec.13.1796226952565;
        Wed, 02 Dec 2026 07:55:52 -0800 (PST)
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42224956eec.13.1796226952011;
        Wed, 02 Dec 2026 07:55:52 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm62387792eec.4.2026.12.02.07.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:55:51 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 21:25:39 +0530
Subject: [PATCH 1/2] arm64: dts: qcom: hawi: Reserve hypervisor-owned
 memory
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
Message-Id: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-1-c8c894a2ef68@oss.qualcomm.com>
References: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcom-gunyah-hyp-reserved-memory-v1-0-c8c894a2ef68@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796226940; l=1244;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=PE1DYvtAcn/zVDZy30Oa1JxauGN/C8NCmlEaIyQiqO8=;
 b=gLqQpxMSlt8KE/Mfnx6jR+Fa1a8wC77phHlXgDyAH/CRIe0Zd0nL5jEU4d0pdK/oiMGVP2+Dl
 Rm+C+/MtpAzDUXO6P/KwlxBEY8PkvkVatrlE0pCK6HvT1g+RxGNY1ke
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX5o3t7CgyVWYQ
 lAeCnQJ8eSQvFJ6sv0ZnnlDHb060A3jPpy4FeTCEZyCO4gzGAf0Y9LlnOyZ6I5//ht4yh9b4Aih
 4x+yuyzt6c9sjNz5qcfZWMLfZmBH1sw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX/IzHzp08zA7q
 y8rNYlUnORWt6WA+d75pgQ5UkVMtjHbuyDIsQZHjADeFY6+J+VYjrpCLACLR1jAS/f+gbNWiDEq
 ESSc0jZs3ErL+oAQl+J1Pu8/MTlfMydMDCjf8vXNNA+sZ2w09EA+XSN0zH/oiu5BnEDLT1qexp3
 lXNcmVjrtSFpxeZ/9hwvwMFb3+m0/1we3TaFWOcLTdsOzpBxULtQmHBlSpyJYvg+D9YYqftQhO0
 nQ58413Byi6irrGLQtT+fVQUFRoFCOm4cSxg4D/X6ZxLlmbrYcAEFUT5kaw/ZXfd4/VbM+RUvNj
 25eKvU9159HiPKlEPPAx+RrvdwtaAneC3ZwTw9MO1oVxNOjzenCxnvFONGkjOZua2KysMXXoYEU
 /EnXbb3TY30ja/gmT+tWw9ytvM9yuXxm1CDGEtVT2mpNHb0hq+dCf19cPXQFj7IRWtY8nOUX6x+
 nWSRtGtf8IDopFkGPfA==
X-Proofpoint-ORIG-GUID: P5xYVEM6x0ifDqn5xnD1nR_uu4oqD03_
X-Proofpoint-GUID: P5xYVEM6x0ifDqn5xnD1nR_uu4oqD03_
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b103f89 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9tXKDPN7LTZH6VmE1X8A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

Qualcomm Hawi MTP is susceptible to a synchronous external abort
(ESR=0x96000010) during early boot while fdt_scan_reserved_mem() is
zeroing its reserved memory metadata. This fault is caused by the kernel
inadvertently accessing hypervisor-owned memory that is not properly
marked as reserved.

Add the missing no-map reserved-memory regions.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf74a1471a8cd25102f777aeae32000..35c15268985beee5048edcaa28a145af8ffb4806 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -320,6 +320,16 @@ reserved-memory {
 		#size-cells = <2>;
 		ranges;
 
+		gunyah_hyp_mem: gunyah-hyp@80000000 {
+			reg = <0x0 0x80000000 0x0 0xe00000>;
+			no-map;
+		};
+
+		cpusys_vm_mem: cpusys-vm-mem@80e00000 {
+			reg = <0x0 0x80e00000 0x0 0x400000>;
+			no-map;
+		};
+
 		cpucp_slc_mem_sub: cpucp@81230000 {
 			reg = <0x0 0x81230000 0x0 0x1000>;
 			no-map;

-- 
2.34.1

