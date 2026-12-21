Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861837;
	b=Y4r8UuprdPZ3V/vSJ6u/Z4jXdj6f4qU9ighcnuW61ybxwJpWJBxgizF44qJq1u8YMhml
	 x7LmBn05PWQ10hFxOiUVXz8ttf3YUfOekX2TMfP4Q13R2DMFqagZ2gnFjznupjrqkiAH0
	 IRRsQ5pSFUzjK19mDWvCEPMfPIdtDg3aqYYosVD5pujGm3VHXdF0Xp1uFd/+XliybAWne
	 pgH8kfDIWne1TA3rBpS2B2YIDtSpeLzoJSS3kHpykOjSV0joyUsjxWAvZmmyEcOHTqHa1
	 H+9VQgLfewIj0iXHgdoCNNV8oc68YWFGYLBFhO8Al7Vt6bZJk1WnWqY9cp1mSP0+TVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
	b=tqEBcvJgNbSgv50SNGmSgtfmqI2g+GAZId/3r3jBm1MAshSLMcW/ztoNP5qbyzh2rHwl
	 dVggG2eUFznXo9Y1gyT+iZ1n9/EMSoWbxY+LKv+P3KVLYJ3rpg1qvZvS7zJrNgWDDD59n
	 mN0lWe2hjFZ4+nKO/RLnQ4/YrJQCAVNrgNQ9dnMzHJ3a2aw/ixQz/Fke74NZSl0/oD5tX
	 YMnlNllP7znoALQbx7dowOoVefypBkVswitzQxnOKOqfVjRvcShTpfbQw/Jh+46ypZ0M7
	 HkroYlxyONISUvZmFC1pgf+BZovJoo6InyYIe+v0O95Y+V++Q3ssPhc8D++FKTGs58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OP9/oPMt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDgfFZS+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C5760A2601
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C5760A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OP9/oPMt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GDgfFZS+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV8Rn1036769
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=; b=OP9/oPMtN2rdeO+1
	/wEU8ars7xC4xOlkh/0cKJkf7zEupGOhdzm8+r9N3cPUYmrX1vUnqu8IsBGd5XiP
	XdirZQbq5yQQWtJn5excDw0U0NqqBWezc0rEHo2Iud2XGvROMWR0oUwJMDJQqVaQ
	JljkjfJKlGneCAqWLZN5u/fcM9KmEj2QIEM/JEe2E0Fi1HMVbaQNXipLFjJetK1E
	gLubzlUIyi/94tCq4tGcyxJVkOcxMLqTXA3rkqf/oFCfebHONGeFkOaHNZp1dpde
	7ASupFp4ghlwPDyQxyU5TI/3fRY4j+/phMPgV2Hxlbvg8qXF2ENmM4c2aDblit2p
	dASN6g==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhec8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1d8210653so471797e0c.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861836; x=1798466636; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=GDgfFZS+JmpuR0LexxGZFwrD365YeMTlwGL0GJRpjdVMbeVpMu099EuNLaB+WuBTEh
         ZUxWUfRvhgrhcS2ZQ/S1IjDqjTTNO9R5njpOyUFeNQqbwilhVDT11RV39z8b9t+qKlKz
         vV01G9SwbD2zARL9MIvqqbMl7acvtZP5rGu+GpA4oELAX2j58pE3Rse0GcylVQaWevLU
         la47cUNdmU0ZjgOeOq4015B8Qbv0440IRaTfeRnN0t0irlctB7G+eG8DfQs3Wj2Wq1RA
         muezmEFtSfF0mCopA343WqoZrds+JKhn/jkCeyyH1fE5Q/91dmvdRtfMOhN7zJoCeFNZ
         CTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861836; x=1798466636;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=XekbefbhmDP6ufdppHGGPVkdYrWzIgYpV8uge9jT7nfLRlGgjk/k8/hLkVNar1sVdD
         Reho1qM63l/BZyNypEogIwUFrxbUJI/pjZemEHIebkNf3PxaTQZvZZwFax8ca+C45qaI
         bmuthe1LF8ZCWjoLrA5Dn5rZwR49zKQjr5gGNCweJQx7+0bgIK+g9R+YAj++utcaw+Xx
         Fcp9zHl8fOcrXhv/vppqxMB2stFV51cmr/PEAFSiEqSfNwRP3JXVeYvc5gIZaL/2HLAq
         9sswe6/nYbhWFxeW6F0YjGaJMjH6cP1QRjDdfu7wFZ+cKKxPYlb3WWvduYcraW0H7qzf
         lYrA==
X-Forwarded-Encrypted: i=1; AL+hErGEfAAaD3c1lmclHaH3hxt69eHhh9Fl3L7XYT9Vmo7JQ2dtpJPvleyP82frtmwb2GqF5iE0mcXXszaP4vsK@vger.kernel.org
X-Gm-Message-State: AB4q+uFlTk6MskkVg8g+Izj/kxrJeU4xqozSJESqElBi3n3P04xwRCU6
	sqPmgH7n5mXN6onrUJloW9cZDdIEiVGCCPC5jdeuJz1T1ek/evqryVU3qdDyGLo30Rg7eAS5+EH
	hBbz12iZnRGuj+hAqvc2K1d+yeTZ4otCk9HPXt4ntGPLBcx/Yu1cXRK4tBq4AYvJk7fnT
X-Gm-Gg: AZFdTZcOF1z5UpjOUvUQ4VTRgceNMeR+srC17WMO8yrjvTxFADWm+bQ+Gsh5H//MHV9
	Djr1N2gchfDfdITuSMaqW1uEUCe9Tp5Ns3lG0K2yv2+Ke1Lzbzc10ItCUW91KkgwAgDVkSaYzsm
	iCZ7X4XTTCtHrpcn/UieVUMDngMQ9f6FDXejM4qfkUF8CdcQNC3YxlVktpwLyeraYQu3tNDhIfM
	PAug/3ktmDAvtWpByO8DL4cKyalnxU8Ix6zvV7DZxsN2x9FiqT1jU6YP9NJTKyOkLr/Ouj2HHj0
	lMYBoNT7rkRnaw+PxmFVX2wwvH2ClLyuheK6kSrxY2X/cIuSqsSrvoRjuzIlRwyr3KTdfFLznFw
	4iDNjVPTD5n05Msf8n44X9UDXSWPd/nQkwGNJoEgGJwNALuqlr274Xx+Hka2xCP6HaQfZ+3vfnK
	WHpX8I8w==
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923395e0c.21.1797861835387;
        Mon, 21 Dec 2026 06:03:55 -0800 (PST)
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923342e0c.21.1797861834773;
        Mon, 21 Dec 2026 06:03:54 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm174951466b.66.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:33 +0100
Subject: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3453;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QV6c4D6ZtuGnH+LZXvdPu9W1NG936v5D0ssM8BgW4+Q=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHEOueXl61riOYv66+kVMyko2E1UXJKknROr
 GVVUinb1GOJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxAAKCRDBN2bmhouD
 17AbD/9ikTorHuWB2zLuaPr6uIwFWd6YkDQ02OVs9VaquFIqQFb10aLa7vvnRbYwN7GVvAGzinf
 P3b1Pit+uGPMQL8aJRukaKWM3aqK3e8xViaU47q4fIsh4vJmm08m8FRyQzUzBdclB1jQDikWoUk
 dZps0/UvLtbibGGAtqbqIemgAXey0slh+ZbcHitNTrVgMzYnWwQqprkIwJzqRmzTT8zHGJopLLY
 Lh14hPv3ocpEbPznTaCsT4zOkrVV1jvWMAhO9igu6HclB9Q23kRUc2JERzmooutB8nWIg9fSlAh
 YsgPFe3goUENSQRs4Q2riYTU6RQMCrUh7pw2Y4av4Agq0DXS3VOC36vf7FAGsiMZ/kZqI5TlVsf
 Yjsy5EjrkAYyJG8EH4Tzsf8nqvEyHg8uZw0qxaQJshfsKY3tZf2yCaDFjaqY3B91MehOtP2D7hU
 8Mg4wCHr8PW/JHHzoQ5MHcPQLqR2oxiS+Jd9eyo7mNoF2lTCqBzPXIwyfIwW0b4/Q8o5k30svLg
 /nGP5VVUU2LSiv4lVZ+Mv+zLDKmVGcYJbC8BHIKZDGD5umNjl1cCZ8V/j7oSBdDuIAZPsZpxFGH
 2UQU6GeCBqseVxZFpSKzFUEXQy0d/cICFVQ4iTz0Z2GTii+Ht2hQViH/fAp6fMXY+WNIub21yUU
 xuPylfCgV4wOV0g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX8Tv4U8hxQNTc
 Mc3KvAIVRev0lwAG6UhQSY2FUOIGvaGG7tlijZ8DAw9l2xDuqrY4S3p0DbJ0mrw7uDTdw/XuT3l
 ekBQf2hAImZZQP0eLmx10DCtN3APs6Da70GajC4W1RU3fUAGszARASQxElVOmGUhjxcZ5gisWsG
 zoX+qsKGTKhD1J+FZfCS4Fr+pZgs1S5y12pmr00sXCxiQ4cZZYJtyeLACUp15JDSInn6CKMbImU
 eFrhMyJOCZB+vnnHIwmXtQPNjrZI1RlGPdpXiJPUcucl0DBmXLgA0C7bw1dFRegfPJ0onLUqQdU
 RPk1Gg+NkZ+4mGS5j+aSK2YiEFe9vBJGhAePbEC0QqdSNT+i/mZi7oRFP9fEAWyGg1C1Oq6nF2l
 ZNmvKDvqzBFCHa/+AGfloxKKHLNPLW4POn2u+BJFYdZAZSe7bDow5mbiNVYdCnhaB+cT54iIdaT
 ci7kJESYFkwjUfZ5mzg==
X-Proofpoint-GUID: h3PQKLrDZg-ZqNqSUUo33k-vmaYjXvZi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX1h72vRO+BczU
 uTejz54XOlSDRWcg9DBDEp2iXPCoSDfsoLGe7svBxyPuh68B+uQ5Cip+4Xnq7UkyMYoztxVfu04
 LpbCBdPOXSxAy9wR888iY1n6etI8+OY=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b2931cc cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: h3PQKLrDZg-ZqNqSUUo33k-vmaYjXvZi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..7e3687fb6a14 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf11_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,94 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				interrupts-extended = <&mdss 8>;
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+
+					opp-600000000 {
+						opp-hz = /bits/ 64 <600000000>;
+						required-opps = <&rpmhpd_opp_nom>;
+					};
+				};
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf11_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#clock-cells = <0>;
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0

