Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279858;
	b=ywc38hx2KoQ2e++4d3p2zmZzxZxlXgXTDS99bcDQbbUxTxPETSKsC/tjVgOgwFwoqHzy
	 lFscphVd/91xOPX1HCr+85tN33emMiDOr4p/g89WZsMMPgPHUrzrwpovY+rdcun+N2wom
	 nnj590n41J9Sm5QsjsGXuzNToeRC/sGMpZc6Pq/m2ljcEuDOltPnmk33WzYZ4fgFMeLDQ
	 LejWZsHPBk0LOmH3npVDQXAafzl9x+1JkcQ9xFT8kIHsMr0ABTXw/eE/KlxlJD1Z2LU9J
	 bsVEaThlAoEnDglOse5GAx9vxyB5+1zkM3iOixRTn2iJnQiVY0x3I1KesVcXolgiUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=;
	b=AfStAHArmSAyXDSu6OAhrrPunQEV9ZfBwJzufCnTiowi5Omasm4Os35pkWRYMDiRylbj
	 qXCS9q5/cKvcJn/tO7ymT1xxdOm3ECMs/DnRg52j/nTOzE/gUFn5MOKo9wbzIou4RJJjs
	 DN2SVYugZ0uHb5iqf6Q5hxd0u4+y45RBLwUsJF2MPwhShWc7fMmiCkENMj6nYnb/mhjsj
	 cD3fN70DaGna/dehqzrW+z1vJAHrbKo+pnPfNIBifYJk/m4sVm5h6iaigtkrOqas1BF1u
	 HlDvQyM9tKd0ZwxlYmJXFl5xeVHc2+G9GANf+NUXjk5WMIMnHPeVMjy2Lujzhu6zJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3wHR2Eo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9KZpdAO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618C5606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 618C5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3wHR2Eo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9KZpdAO
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336I1n098591
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=; b=I3wHR2EobxWDXj7G
	cR9+57lDi//rWVZuRqDM03TGeIpUVRbjwK1GP9K1026y5swsK/NiQNqwo75e3wo4
	zNFxnTJaDKATLhKts5/G8jb0o1GrqVamFGYURdafI+eqheiYivyDN8XKF/ERjs25
	gqhtRksn/kcmH9+3qH9xZlGK/tPzxuhh5VFD5463MhGg7L5QGh2Ez1GlhwyKxYck
	0Lr32EofNS2W3wYQwiLWTEBVpHoHX8LKFINVjEl1MZMXNFHUINhuJyyWqJE+O2iJ
	EFO+FL6FQN1uwJNlsYvIrcr0GnurP7io7U4NRoG7Kl8PA0dOVZQpQbG9T/N/ZUDH
	cLvpTw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjds2a8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:37:37 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3854627c1c8so18100780eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279856; x=1796884656; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=;
        b=O9KZpdAO3Xhcs+o6dMyxDwghiEL1NYIJR+sOc/KZj9xgr5IBdROLCCxjgeymJ2Hkac
         LybGYf/iBqbkBhL3haiV98LRB3NAxwYQlTtFXh0pAWQSBwegt/QQnYCXoIgkP9fhf4dD
         lPSJpiLCj6EUR4EX/ivpA27CGvZBJ15pnn3CrACWBgy5Mgu0EgPtiKuV/p2fIkXYhBEC
         5bFC5t6xlO7TfOsVF9afhjFA3aXgrR7LtcCPEFGJxjsO6l3RshEFdpX8RH/kOW3myKw0
         tcKpH31szU6SvYiqpzbfAY6ZoHvy8Nl4ZfoZWAPSKzZ/ZLrrD4gcdSoUjHOcGW0d/uCo
         oQpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279856; x=1796884656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=klD5T9nAyjgAfVqnqRPz7BTCKzHQpRYtKY11u4RF2A0=;
        b=1Tj6EwJToKIdb081rnJzjbPpSKcbs4Ck1seojVWGxZINSELMsX0qc8ZZPX4Zixepyh
         VXUOzRf06INLXQt8+YYXykG9mp1Tj+gznquC29SfJrWdcHPbul3AcysSlPiQ9cY4SFvH
         91ZKD5ckwpHw5SA/ycuVV8+1Gg/TYvPD6l+4ue90iq8LR9ortw8dIWV3D+ckx9454GN5
         nUHNhN2D1sMHu5qNXCZniXs+cGPM6j0eahJjbKTH25bWiUZQnTvsKV4EpuOlpwI9mCnX
         /lZsubk1NJSO4IL0I4HU1sp3pdzDjhA4PJMvTURJvmci/vB+yBtGRpM8EHzIwkrr9CVg
         Q3bQ==
X-Gm-Message-State: APuU4Z8v/QZhJ3IgNb14WKW723gV+NxI55OQY1dhdBrOCLpjCmP03aBv
	R3ZEsN9s9QY9PritJdL/gw8d7u/n8vDffSZK2UkhvDVv28ZodHdr4rfRwLmge+PU6nGkhNl8/Dd
	sCVqtG+1eSClS8qK7WsNVRX66PCeuyZByldMCLY8IvzuNufCeTH1rM/S6WXgvSrb4a3fE
X-Gm-Gg: AZFdTZfW0VZSZQlTDJ/WRYPNEtCtM+Es92K11GWqHCwgU75AMPliXvQjNBds2IIKkgQ
	8KHIWU265/OzbZYR4C+sgL460G+RosGOSf6o3p2oRRKVYtXT1BoDYhbcCvFSOqn0VriyYrc1CIC
	VXT96Rtoi+oC0u76LqBiQjyTGVhPI/rxnAxkACktOKH9bdjiVBxM51+mOHBWnw5DB20wqfpxsrB
	IBV1OT692urMGDx7WHN9KPBjQD7fs7ldwLfufR4uxCb92iQ3V/BL5T1UsAXU5EVBHyy56O1c9vB
	1Wm5uydHbyEK07nPhaILC01c1bBgDqb7ezaMNU1j1QCETVdVOxAD64gss2O6ViaAQjA6v1zQ21c
	OAIthv+nPZZhPWZ54wnYWf0xE6CAj1ltXfUJNHBJgMTprmTNtgHRdYGGrPrAjt1Fu4xpwqjNQTK
	rdtSO7FPcThDOTKRQswRGDMjyulL7wIrWBN4i4bj45lbfIS2vp2J8SvZxZAp2VO//IUJwMSypO5
	Mv1cE5a6UoB
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr27261724eec.19.1796279856300;
        Wed, 02 Dec 2026 22:37:36 -0800 (PST)
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id 5a478bee46e88-386c6dd2a23mr27261703eec.19.1796279855694;
        Wed, 02 Dec 2026 22:37:35 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:35 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:19 +0530
Subject: [PATCH 2/4] arm64: dts: qcom: ipq5424: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-2-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: VUh6mD3qp2N4uDtK5nzEHUhOq70MFyDC
X-Proofpoint-GUID: VUh6mD3qp2N4uDtK5nzEHUhOq70MFyDC
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b110e31 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX0kHwHAoKDsGs
 YGjwHqqtHH0I1o9PAp1G38fvl3R93e3KeCGriS7EUVt4wfhrP7dMwtLuakJVihPTD3bSWXar74j
 /S1xUwKxSUNEXkxK1qoIV4uNNJ6KJWc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXzWL1ELf7O/CN
 Ahj0SZ0y4I0jRY4W/o5fwKBimSokabZC47KLqmnzuOReJxleRT5Naf3WbVbTx3pD5rJcpGbKqqm
 MVYZRBcp5bnAPsP5RZWwYgDO1rmVa3XOOPV7pWviKrqMie2i9FTDCL/Mu9bZqNSbIQKMBSawB9q
 JCVYsJzZnBHWS/dYSDJPJD9mbZTRi2zSYXK6hEnhpyp+F5LfZM1gI225wiRxQrKDMIGhnEds70M
 zMqB8jPcsqJGqBtxnKPgmoRySm6X0wB7haQCTgZ3FwVnQU0DLiA2GuAAMTTRbK4iz0l1+F8hqZE
 EkesGNwinhVo+dL2Di4lc9wAd1wOQhzodvsnCfRGw5yjjd0yjRcgMYBgfKL4yRgWwFQOOvZtqVA
 JTPa1nk6f3j0KjNG0+8LntgK7U27SKOPmBPKxJa4UEtmaOqNJAOAvfX2GZH0Pbn/XsjsdaiZPDg
 wk9Q7XJsHMjo5re6jhg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5424.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5424.dtsi b/arch/arm64/boot/dts/qcom/ipq5424.dtsi
index 23f851e9241f..16e43926d31b 100644
--- a/arch/arm64/boot/dts/qcom/ipq5424.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5424.dtsi
@@ -566,6 +566,7 @@ sdhc: mmc@7804000 {
 				 <&gcc GCC_SDCC1_APPS_CLK>,
 				 <&xo_board>;
 			clock-names = "iface", "core", "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 
 			supports-cqe;
 

-- 
2.34.1

