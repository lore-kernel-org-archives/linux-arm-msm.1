Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145825;
	b=drHULEIxshttK3fWDfQV+3nsQe3xM2M6MhG5ulCNxH2Ddxp2DE+Wxs5RxKru/lVhrCjN
	 H51zRdQbCh9ybO9P1/zDdGbqZPaNOhzajZVkh3gShUFIpjDHWsaSiJJCEnkYlv119ZtAP
	 W5pR4le4wnzLcCWGkuH9bwg7g7BsBPUY1fxi2wdCVYj9xtHi3LLOZY9O0qMnuTVWajLxD
	 k4ukmXdArGcyLJo/QGEf93ORSjoOZntOVlBRM6WIOHqs9+7n6+A4ihwVVk4NjV0jfcYm6
	 /QrfEEnyLZOX4lgIrQaIEtoDocuZQn99TQ7K+/766cpqY4md6XYnvq7z2aAD/DnWmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
	b=VEVf/wuYG5O3fp+cuCAne8iDM64SpqHCiLUF+0aCYYDnEE4k8ruVUB73jm3bcRGpfzoR
	 2TUK5PMVGc0OD2RAlbcNi73d8v/jcdFLuPuQBPEq1WtunrNhfGVRE7udOIVuJ1cKYghev
	 QgQjH+n8YN0NroESOOLBmRtjIbhO3JjauJQ5EzZZhhnemk+15vfo7qX83sHjx6aD+9rb5
	 Dk86iVlb9fZ+w5H4yTMHYjw7itsCou/1AIetwUNeaiAcgkQnQ3v8u8LfMDKlGBdYb0Cbr
	 HZ1U+1ATlw6FA02Nag8ap3bWPTUwM8lWWUAqVU6UQKqq6UyjleUmWBfgrynjzPLXRKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ao1zQ8Hl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GE3nW5c/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1FD606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1FD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ao1zQ8Hl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GE3nW5c/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F78dW2749490
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:23:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=; b=ao1zQ8HllwWQMAcM
	Lg56TaMSPk0GWzw58gxju9UDHQO8vDkHAWAqGSzLgmI7acJMY/pDird5b3ZALgHH
	VPiZwehTO86JldRthSslApYcRr1xtEbuSh86cGaek4NLe09UztOp87uUw1qn0d1N
	KigfyvS3Gw/etcDk9NYm9gC2looEtdYZRH/iPFN2a9iANYD0y9yUOHkXAQBVLv1V
	ZLZnaPFcu+SA44OzDqxL9bqotg4uI2SEMpWr2nLYr8bBbrEmzfi6ddbce65N7RKX
	u3OcClrJoghKbPCp1SHuuXFQ6A6RRMCcu8jbQ3gipxYdzI+kXprlrn6E+pnnQECM
	SWyryQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke340v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:23:43 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so11116458eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145822; x=1796750622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
        b=GE3nW5c/8KY1b7IThs6o0EUDwQCoDxNgbBrhVu0ZUSpcPwYcMIBfkMO4vsyfSe0Wkj
         AbDUiaZ4OMk+E9iikn1nNYijDjPYr+KPpveMwU7W8FqD6BQsW2S+cDAjvm3iZxZBirFi
         l6MfkLFFlN++ksUhN7INIPQkDHBN+mk4KjC9t0zjr40KLXQsZa0Gb44UEdnpKyC0RpVP
         5ecGK9NinY2tDwjTHS/FuTr1YwiOaeYUaPCCAet+KMdK+ZFHgmzael2x8t8vaKzfAj9T
         FJVsvauMreUswSa1SG0O/SZbQYl6OEOIsjCZdhCVy6P0RBWITHfUzCeMgZeLynnSV+3T
         tKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145822; x=1796750622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
        b=sa7xDAKNBJCysuHedXo1pHLd+caDYv3I8XfqOAWYLPS0QT6fYLBXK8Z9SQX4zBirjK
         ZKMSzghhTFwrfVs5FYj5YS9skV65YhWrpeaUKx7XUas6/c2ID3udw9+V9c6Pls+4PZhY
         AXi1Vhwvg62HBmNhGninVnsLbcVLWPUFos2shGEnrZ/uc+Z37bCr7/dep0vuKjoN0Qav
         7aZopZr3xaYrXQ/ZgDL/exJCfOSHFkc43/pjlBFgIOFdm6Ul+RFJYVjf9sDS78wqtA1o
         yfGxsKG1PxqQG4SsihXqM6gTp3BftH+tp4CS2pQNlNOSoPZ5R4AvAcmO3RanSjk/C70l
         eu1A==
X-Forwarded-Encrypted: i=1; AL+hErGSjntaqazTsLC7g37KvUje7gfNFA9Pp481m88yu7HywYvYdxPzgX18vhV/OTh9SrQCVKYkazo5+k/oxvq3@vger.kernel.org
X-Gm-Message-State: APuU4Z+REcXmBdcYbzDmhbgk0gbl2iNh6NunzJOjH6wmy906JEulp6jx
	2XhMtam5Z15c4o+f6Y86cDUYfdGmT+ug/QEgCsEDOJDvB0xxTZ/W9FKWjmIpfdH3rorEgg3O8dI
	8ednat+URPlrUfXEItjxNFyHgwiI4KndbvcnUXmI8nkMqj6JgUSyUv/SSq9a5Ms8vTDcL
X-Gm-Gg: AZFdTZd+0Iul7xJNY9bikUSjwPusGZcj6+qatERz9uNiBOeLJOktMS+VUMolJpLW8nG
	ZmqpUyO5iQYLseUM8Y5uGmS7USQxMmk0PQGFjr/mq7LWBGFRC/qYe7LxxbMeE3+Jxh9jN1IJEyn
	2bngyFte8lpUBoWlDGjIPLhgF1Ktxg3fwtTFQNKXZUHEg+UOGnzFGoyRgLIn7EeQwOPQEr09c2r
	zUb8qal2rAtg5bSQBTdYBD2h3lQa1yipx+qN8DbO+qNGCTERfZupNFB2KvVbW6W6KG8b3kyDOsN
	o94oD0TsdC06pygIfioOSZrEyOl/yYrnu42qD83xu1GZ3CMoIh7UH12EdnCkheakIcNW2ym2+yR
	CiJAX3JGzz39U3FI8DJsm7foLqbp7AV3GmAvH3DIqng8aWXhUJJEz7CDQ5NbjVD2ACiEbabS+Hg
	==
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr41301228eec.22.1796145821989;
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr41301197eec.22.1796145821278;
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:21 +0530
Subject: [PATCH 1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn
 function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-1-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: HL6VHH3mhb-JnavTblJj8vLf6hiIwdRe
X-Proofpoint-GUID: HL6VHH3mhb-JnavTblJj8vLf6hiIwdRe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/Q7pUs2z+46w
 BvHvfdOqsJ54+RUGu4MOpuxJQlPVcB2SAO6R4RzeRKkBIad5cE3k2QmSGBglL7eVRKa3nFhMpNl
 iEqkaIWCF0uwLG/Xon1UmY0i5qUGeWSMR4EwD6yKJT48rdd6qCEkwuuUpQBpcu6mLBD2+U+0OUz
 nIPEr2v5+YuMoNsTf15TcSSCYhpxRhEOWsAIui7yXAlBOxKvhGIK9LDO6LSvANOZyYb2wq3A7xD
 AN+rckPgxQr0IJpgHzh0xXTuVwkuIzuQWKVoDGEPG9V8DF9FonQrBF8WwmAakwfBDrvkBVUMNGi
 eXYaKedoZd5YyTRtUTH1pmhIcxgocy4S5gxXqZ/nYrozT5SdDQADtrWcEfYh8E/q//f9rIoAoYE
 s0ZIFgyrmuBqmFOxxDy18sE/63yv2dTB5jvqwdB6SpPJW97N0o966B+kyiYwOfgaogzxotqS64v
 DZn6j7JxmeYr75q29oQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX91l64fDdc7Vk
 bwJ6JluWqpiR27FRegbnqPPBx+kpOAt7tbmx3S1cA/wpVKFkupcvifk8VSzeS87iWWhDfFkiRaU
 XezIV+YTEAEhLtKuAcXQljPz2B163Ow=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0f029f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=UjB9yfaNzMRy8ciR3xkA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
X1E80100 SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
index a1333e0743a9c88971cb16dc0a44b5ccb67a9d34..81b3399e70bacbf80e3c21c0af6fa29c06464be2 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
@@ -75,7 +75,8 @@ $defs:
                 ddr_pxi2, ddr_pxi3, ddr_pxi4, ddr_pxi5, ddr_pxi6, ddr_pxi7,
                 edp0_hot, edp0_lcd, edp1_hot, edp1_lcd, eusb0_ac, eusb1_ac,
                 eusb2_ac, eusb3_ac, eusb5_ac, eusb6_ac, gcc_gp1, gcc_gp2,
-                gcc_gp3, gpio, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws, i2s1_data0,
+                gcc_gp3, gp_mn, gpio, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws,
+                i2s1_data0,
                 i2s1_data1, i2s1_sck, i2s1_ws, ibi_i3c, jitter_bist, mdp_vsync0,
                 mdp_vsync1, mdp_vsync2, mdp_vsync3, mdp_vsync4, mdp_vsync5,
                 mdp_vsync6, mdp_vsync7, mdp_vsync8, pcie3_clk, pcie4_clk,

-- 
2.34.1

