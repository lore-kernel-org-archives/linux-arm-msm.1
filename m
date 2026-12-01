Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155188;
	b=Sfqab7Xo5W6pednC+SWsspT9DK9dcukqX3PIdJC8BiL6PJ/lWfKCMnGMPTDuuGERGP2Y
	 9scRk/Nn0hbAsaaFHpEdGsgyBI7Pat1FqZxH6+ieJF0cnkEA9WxqfQQNySVaoVDpEZiFN
	 dkc32v6jahK8ThOOxrXK2keYEIwTHteDfBY1hds8FIE6WPkOAQhERNUUMZI+qRsg7LTr/
	 fcsb4WVBl1IsobuICUbcQ8Op4OAfj7VlGzS/6WvSboiTOPj78csUwCR9VStFNgpmr0LEO
	 pfKBa6A2RVheZ5I0CFjnS32v8fqqLzbT5k3Rkv72hkll+h6ccrQHUH1rl4Mjn/Z5kyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
	b=xRMdM2tl7943FEAcPAXHyZyYKq732WqLkQ8GVb/DVXnIlpTgFhomPCHFVXItECCqnb/f
	 0mgCWk/XvmLgUCVgaxPJVW9i3ZllWcVo1zTeBVkXk9qF8bvSvlUZYuaXeprEnjCS6tFG7
	 hhQ/W1dnQ15fYSoa714JM0CxVO+Io4ZCka/KxDNznrOv1VjBM5bUIB5G2UyXUaXJ0KOQd
	 wiciC2/75uQt+pa9GR7Q/iuZ+TupN0fdE7bxl7p3mePyXuIHm6Hv2W23ZzPyL16TvBcPi
	 FzjMm+qQzmoRkKy68tsi5ha8/1L/Fy77fJyqmbE/zojZgCn0tBrCKpszNZ3fJys2gHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cDIbCNiS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Al5WuugS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48CE606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 19:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cDIbCNiS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Al5WuugS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JckFk2727221
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 19:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=; b=cDIbCNiS6dP5HmiW
	XGsHLi7AeEC/UrwdYjaJGuuGtJCMnSTGtLdEDBq2YuWzuo5j/wu421mPmq00oQjZ
	NYT1lopCc8K+c8GwVU7UlSLqQa2IlR3Be9vaNlvc6RbquAjYl9xzpQ1f+ymbYZc6
	Z665b1GKvKnnBgrYDqB/FDw2ntGKNaECD2AMjRVjnSFTlqaL3HHTB5HhtwJCXZN8
	xEPtEExfzUuRzzlSVX6HcTBv3JtwGH7uhVEKQZPRZ8F8j9qpwajV7Kw4DaQjAi8Q
	eNYeipXuCt9/8DDFv0zuwH/moY2RjkAfsdY2unYfAmzM7YMSPNnI6oIA/upHFoWD
	vNkulQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0829j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 19:59:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso17952206eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 11:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155186; x=1796759986; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
        b=Al5WuugSLkmg/GHd0KN5Q+rMfIeIA/NAwc6CwYqnLBxt4+lV6o0TdsXKI+A5KLRZGu
         LqtipKwnIl6PaGTAtcCtz0ot6UYxH1ZdqnKiUMT73fcDSeHX8jRVOiVp2gYiC7tUcbr0
         vfKGosRwU5a0mEiZWueYNLV76xNwT/A/ZgU/KT8i/cvsbAbjLbd6AMU585cmX9VLAXWl
         bvwUdQecpVL2lyCNn7vkxObCQl3xuLXNdMK3/01q3Y4IcqUw/jBmkfT3ym5/vAd1lLau
         fhS3rS331nWCNy4MBr0MzWvr+k9chyKqV7jlTjrcmG0YW59xTidBKsfDglb+OaAVcPYV
         n4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155186; x=1796759986;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuMlM7MEtvleSTXWUy1zudorKCOFhJGxu4dRaTgdaCk=;
        b=eBaigUK6qeCvbJZz9+bOgss3vXdabw27uLURISo5g7Xbkp7yZSc99kMWYLzJg9yaJu
         rYmMQofBsD0bb1bIkJen2KhnjqGJMQm06qzILtgwhvkC2deupCTIoIy0xDU7sS+NkyD2
         +9ltHOr453Z6T/t9qeM82046PAHQVZ/V14AakCxfbS68wXq3Mp1+wu2dZEA0DkwSQqml
         ZBsvW6RefBGemfe3Qj4dQljNFwWcldLcwNBX+CFKpXjli+4K11DZN6DBumY3iIPjtR4c
         R+WvNtGD23muwuatan5cRwlgNCGgDclvlDxV/OyrnXAkbgbeJeEFahAObqBCsJxI5XZz
         ScuQ==
X-Gm-Message-State: APuU4Z/6h8wy6phwgZT5qqsAZUNc8mD2B3e4Dr4N2pj+YoVymRBqNE3W
	L4dbEMihc2XDR6QMQvaUrdZ7LL/4Hg/jQ0qJCi+w+DPQb02/OnFeUmA4u+v+NF8ZBLgp4RkzTEb
	rvYUXtMpNRk3V594AGYYhZFmmO5YHn3zrMd4VDWErqo33QxH9t+WPA0W825kp3BusjJsq
X-Gm-Gg: AZFdTZfO72pkQA7fVx++2E3bwBRjIa7LT57iv32YVjCKZH+CjsVqj+o6ZYEpBlK7Rhi
	gARmkYeKQOXSStKOxjyAI5cCG3iGPfS5IWIlM+nJQY1FK3GHFpnyFXzhQchS5waqol0fFP33uDV
	hFXsDVIKbtmjB29b2Agcycf5UQ2DEBTor6yrA7m4Q5vFAqpgnkcF3SXOH95FQsslpV8e2V1XeHL
	nIU/tSp1oiqdhqAOUfBdj+9UP6rE1NCiOt1cMOsBmR6fbB5nTIFNCWqNxi1AK3YaDUn1wUFWIdv
	WKiHsoq9lKypK6uBLFzwFP1JVU6M+IxLteU4K1yMCfsz9Ay5jhFJmzhA/0gRsCrDGWw1FIPqp/8
	FJtsLBcMBfzQyQh6v2hmvAd7sLgFccn9FmzRRsmDaTqw/7+FNKi7zCsVb73VS2oZvnQ7F5aBjis
	5EMII=
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr33111209eec.17.1796155185521;
        Tue, 01 Dec 2026 11:59:45 -0800 (PST)
X-Received: by 2002:a05:7300:b089:b0:386:9c9f:83d8 with SMTP id 5a478bee46e88-3869c9f86bbmr33111177eec.17.1796155184858;
        Tue, 01 Dec 2026 11:59:44 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:44 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:11 +0530
Subject: [PATCH v2 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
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
Message-Id: <20261202-nord_ethernet_serdes-v2-1-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=1378;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ofEnJXk8zVv3rkhXQ1sEjBCLQV0XcK1Qk6iT0A2oP3A=;
 b=a+b6ij9oYtuD6pfJX17TDiis7TNOFyQYz4SGqY+BNk8pfJJqqhoi6IbQoORX4i2DErVTUsS2n
 fmb7iug6+WzBNeEzkaeqOfER4VuMbJsyOQg2EAKbhyKzFxxtOixmTzl
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX1vy63LEPW/C7
 /Nn7H5H/ar3hcBvn2JQ5u/Pc8i0zqJKtdBIaB4nnz4acKmpOkh7ZNdN+w4OLfmzbWYoJ5CxerG0
 0IrGBaNyXerzczAZsxZRLpZ6tbDr/d998fCZnU91tlCIF4KSqUuzpzThyIdvgfMXGh/7XpzIfyW
 Xq+IH1BKLG10BQ/ek9wnHFAvIx5n+5JcrjV3kSJZQZLTQF6mGdUhciXSsaT8yWmmmAwFg0d+iEH
 RAk6syXKuGbznzD7ABqrDIYS00S4Jn6L8tcuCvP9RCikvRYA2wUwWjxyFJ7Gn1UGHf2438SVrGM
 L/xMIrZ7jaJrtwtrz0Pr6b2KfsqUOKq8fa6JdejSpmXeKk4ly85W/4Dq7P2x6DLYX+1YB8nY59T
 2lgmhTMa8UnozJr2iZNeOo0AP1j5xPVAJqr1qw8+OMNCF9wC9BMkN4/Wote0uvgaB6CdyARkQCj
 h+JHfV3QaOTALlMSIUQ==
X-Proofpoint-GUID: 9-zwgebCgBN-76uPliRBiD56jEcVZSZz
X-Proofpoint-ORIG-GUID: 9-zwgebCgBN-76uPliRBiD56jEcVZSZz
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f2732 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX5k2PxZVBG1fM
 dW9Iekq1Z3bqL+y+0Qi1FnFzcbN3bOBDZiumxfKPoaBbXHYsH8r9Oi+8XuHrFNVjGx5mgTUAUjZ
 iiO8JhdKGZRXh7xS7BRtBb8c88Inpf8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
I have picked up the review tags from v1. Please let me know if you'd
like for me to drop them.
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1

