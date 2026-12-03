Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309627;
	b=QPKLGwhPtB4wA2UUpEB00Iod/tznGEqjdjHx4JxPf+jLIsY5sSsy6mznYNW9jWFokpWN
	 DWeVprIry1cCfiK3IT+AS6QIEzwvlcJaKyBOrv+qRqJRjLnBKdRtACtU31wXJQkq0/z66
	 uZtGbPFZ7zGcrNKDPRDPTQUhO2mC18vdJu2+q6vtvif4vIce8R1eCXdVEw9wFfLKWXqa1
	 2o5HdwtaO6y/Gw9cKyPpf5gi/tJwiOl53nOR94pHjUQz7KJrdCdVxcGNNTozx+yoGYAW8
	 k1RMHMpIhX4NK503pZNw86v0kWPSxVuybbMByQpwsTBe7M2xEKg3u/M0aEfoDZK+t9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
	b=qKz5MPkehzbxbGmGDN4xfYZExEYom7P7AhhW6GUGOgaA1ksJH0o/tzUzeDZS5O/FwnZR
	 btbe0MlD/NQATeqZtNmi+8rHN6EMlTmM6cjHsHP3ltRtyE0zqM/uLws1A8IGrI+AfprBx
	 8fMzEdHlH4olalWRg/pyLOl1Burh6/E4R0ukLjDWlF66cafIIZRMH3yDBsPq+Zif0JPWu
	 K5p4UCZj9DZ5mcKZY091zUr6xYmDXFghEBesVAQlPJ5QzUoW8nDZ//tTHrbrU70423vXh
	 t+arCjF8fzZEUnQbQf94W2bvG8e/PHlN49yfJtmTKKAMIssXTey87joAfmDiCVRMCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BCA606A33F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BCA606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY3bH784099
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=; b=eRSRWBylViU+QOC2
	puFEJEuqVW0z3G99xXr1Ora8rv8q6ruNsIKA79E5gsBIWb4AFGeWufSxTGuznuta
	XrMkP2WJOn/TCdkjnQbZdNTKDQoeLA3IfpH6j/4uKAHGRhHqdxuAym/vs90vHRFC
	sMLf7XHP/quxSB6uL31VQfkiFYg3n/6GGw1WKFpT43l7d6mNwkYUmZV5wONVZskp
	u8A6PprD9KIxucd3CxpLnB56SVSotCFaXpHDLdKxO0zzsP+6YNGy8uqbJ9S9qGU5
	rdMqaB/c/z+shsKt3z6AFkAHGPKSoNSkLaqE/ftfvr5G/DSGZc6H9zWZnzjsGpVJ
	k0JX3w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cns5ru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:53:46 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso117459975ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309625; x=1796914425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=LNP+MoFyw3gWnz3eM9aRsCaWycZAPCT8Pde8kRUeDBQAjJ3tYqiWBy0vG/k4uYZ7TK
         /Wc3d3gRIAytI/uMycN54Hb1soIQaLxXpYU7hF+UMhX3QshLDUeF95zlgbb66wH1NatO
         +HoHSnHFB1Xc525oGz13Y/zAgdl5Glte3kBVdvDpToRz05ruxU7iPcHBK7CY8h7UB9Nc
         xYXfuqYuSyXnN3h8sY+QTsvDy4V/+1ZINCUGUrlBcRlylmP4tA3FjBPWLPojRQAd2GGQ
         3ZcAVUOiYVyZ9KqpZbTPm2Ks1ELT5QicF8iHFadM81UDr/sXbO/eZ6PIn/braOqSnrZh
         rzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309625; x=1796914425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=WF2+ziVMMjqHWcwR0UrYHLHCZuwN4wVVGlDxTqHb0SeYBz46AJFDE8q8ojc7/6sYfv
         w2Lmv82OD2uIn30czLughbK4Wf4LR6ka1k4xI2cq9CJEpPlb5lrO4jki88F4l42/ULDo
         EL+CCWxwbkKJ6ON7sM03iqUUa7LJJ2++z1JWetEgblG5kMQNZD5TQRrKUFew1Crxgd20
         CV/YFy0waQ4PiKe8BDIxc6GAG80I8iM5GtapRJXEw1gp48XhbI0KGei5q5Chc+xpXiM7
         8QY7cHONfDYt1Q8WpDHx7YpTq54FeULb/pKetprgaxx+AtmJcbrlntX6fHL5XiLzzfJL
         8BrQ==
X-Gm-Message-State: APuU4Z+eswWO7weeqrq0nSK/Sgid0jfzWHn+0nfMHmfJZYXjWmU6Ad3Y
	4KeldPGXNS01H6lAuwcvujtgrsjMc2CyeedxQrlMpwLAoAj0Q1+YzuOZGMQZAhVsqAsaBuNkCM2
	cmVhX7AB+tdrZD2TDz/ZfJOY/XAcnMVv1RCgk6eVfpqBm5ndREBJb6pAD08d+7s/wJNf2
X-Gm-Gg: AZFdTZc8qlWRzMpkhtRmetiiKfqt2ChIS2d+7wR4TqOTv3mXbMQfhDAz5PozhJDRAGA
	451DnSk8fDo2Y3gUsO7/tBHiCIM5DPO84lXqBhqG4rVeijqbaR0c6RTfF4MmDhKZyoBE2qR2LCc
	aZmkEOI+I3jQfQbDCQk8I8qoLXK9xhyv5ZHDlia1urQ3QbJxYpm8B5q5ootICwm9d1LAbpSEqGF
	XA4N0Relv/HJxYvCas3Nk0M5G5TNvHcgm5FWSN4yxOJca6CaDLNv/+2ktQ2zqh2xoUWcWnJkhsn
	KEnjBD8XcJe2oR/k05mAhlAHQ8sKe9XUkd9UQesLlUZqLIs2w3Uz41j5stGaOgZuTA18bILculs
	/ljL0RsoytcY+S3TccQ1kQkTBEzDrvGHnByIV/BvlAXmEKsRk046jhxa3SaMxiFp+b6EgGXYkup
	pt2upgNo7rqg==
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435806165ad.71.1796309625223;
        Thu, 03 Dec 2026 06:53:45 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435805845ad.71.1796309624695;
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:25 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: uZdh3-PKPy0hc4FEa6APxk1gH1D_ZzXD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX//Z2Tze19XKE
 mmBxoekJdlhCbSEjLuTfV/0zcDUNYnbieZ6cCfKKCC3tx6nC3dVn4dgAaP37kGBJqi9MFIG1aMu
 FoZRfRzJ2YfAkIJzBYUA3r0hIF1nWKY=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b11827a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=GLNDWE5X_zZ5THuBk68A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX+7meHBOXiuFq
 8/KpG9CQxxELyxKmkBlESfyg8AHvCKBWOa0ThEOsoC3WsK/6cHwOm3TX+QIgJZ1fVnjdN9bjfdi
 0oGKuItukAWVd6hbd0TVXtDbLJ2OfsYP/QegRMEmW30iwo2IoHVqsWjw90S6Sq/EYajC/S8KdA2
 2qDOdNTaYHtwze3SmcwkPlVxYDCYh/e9gYAnmGpk2Hu8rrH2KFzERYhu7EY9RG6iR/KO5TGdh6D
 fcXeJvpOWPZY/63eIpJE4LP8RalUD+Fp93cq2dRTbWr8XDG+eR1nS6RsVZG6TiGUMDu+jf9nnHV
 iLC2ZH4O+hJTcjXjyeXYKcjO0XTsgzPR4pa0fQwdhn0IPT/gjBkZkKBv876ynQpFhjk78V62Xa5
 zRu7mmax6VL3PdrOlo0abvaa/CCmt37PIj2U3w6Gz9yf/ao//rkvzTlswq3ABhf0JGDmVs+hOOh
 Tb6xNTtidsWxQJQKZpw==
X-Proofpoint-GUID: uZdh3-PKPy0hc4FEa6APxk1gH1D_ZzXD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
describe the firmware streams of these remote processors as well, just
like the ADSP, CDSPs and SoCCP already covered by the overlay.

Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
apps_smmu_0.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
index 50c5057f6683..cd6a1531b2f2 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -10,6 +10,14 @@ &remoteproc_adsp {
 	iommus = <&apps_smmu_0 0x09e0 0x0>;
 };
 
+&remoteproc_adsp1 {
+	iommus = <&apps_smmu_0 0x0a08 0x0>;
+};
+
+&remoteproc_adsp2 {
+	iommus = <&apps_smmu_0 0x0a30 0x0>;
+};
+
 &remoteproc_cdsp0 {
 	iommus = <&apps_smmu_2 0x0360 0x0>;
 };

-- 
2.43.0

