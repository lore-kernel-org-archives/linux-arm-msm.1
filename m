Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986453;
	b=aibFpSsRhhfWdrAWHsfBXNa4cwalIh4779pUpxBL3jpBj/68N6P8kYPYuoBILsp6CScN
	 tXLz1SbE3R2bSBmV7FAXuuwQxXlXC5nfj+Qnoh8BLY20veXAWy4ALSqCrN1y8TXcFUCFd
	 gTtcun6C1iI+6Bt4dDf5IHEFSfT9GibDjukfebEuORRrfsWihnTDRzf0LOIAXai8PtFZ9
	 468b9ax0VHnNAavOJ6D5WU8rfX41A/skRjyAXqGVzGu6gbZRT+yQCteAh+d0OixXusNF1
	 xdvxNLtLF1hYJ/Ac0GfNfFBdpkHVgQlF1yCLTplaSODVqSfOQ9h1Hm5pNS/sYC2nENQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=XrKyD9chMUWzuuG8PaR3Po/t6z4zg+9Y2n+hXspNyXi9kU3w6CE5plpV+m8M0PIwxr/n
	 VWEaL+TKQ1kOegPa6L6w7QBUXEmL2VBIzi/cOtbwzntF7oxocj1+Qebj9XgYtREeXpMvO
	 SYd6PnN9+PRvsN85PWmcNH8l99lbxhdI8YfbYK8k6bcKd6yhVr4MPj7JjALHzU7zRmqhV
	 R1yH1odGlbYyY6h75rOKWsKpuCOd/7z+IJYMezO7vwwMSSfoB92+gZgqII6syS8JfdKbh
	 Bajm6C7FJurMBgLfBFiKZLTvpQfevsQf6+FSaeJAVXNe0pYKw7smTa/MN0XJcsgraZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuuleiNd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC59606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC59606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuuleiNd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYXd2956638
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=j8TGEfhHSoSP+VaW
	sBJ/e1LvzumQkMMunICGovhsmINh2aL/UXLgGarFoK55WMGQYpESA8EHR/1VyAX2
	M9XHx5CICorNILmT8eAIW4+6eZhKrcYBlRjbvfqsi18OcVVHWqKTkicX/kvOig68
	dJB5EXrsnOn3Q6Xot77tqEkVVlwX//ui5giUDP0czF1XwQlZxkhSZYn7dbP6E8eI
	642Zngmos7FGROth+hgW8/RiC0GsWooZt62B9CQJgS8o/RvxuHpDNBp+hG9t9hYY
	CFX7gfWt3vlTzpHJb/jyQe/8g/Y5H9poh2SA1/UIpNrUTepeGNrYhkrOY3Hvfw4R
	4vTxqA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2nr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso676617a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986451; x=1797591251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=YuuleiNd3NU8SeTCTuzi3YH5jn7QiAReeMhcaDvCofqEXL6siOaIKdCXs15VegYmcq
         ZKrFoRnGtWJwLVoEF/HAwivMeBDxoo3fxzbYxNFL92IaXiUaXblaKgoAQs42e8kwJqxX
         9vMoNz1+IOJz+788/Hk77CAK+uP+FYryO7R+H+pu/6X/lTEe3gbtPs0nZwjkUHTEa8MY
         XkHA1V9DYAAyzg5q65r2I2tsSqtfNchja/WhBP3YLlyqnsUyHEQZ0QRuTDk+R4bS+xHl
         bBXu/MUqE9OjIZIECl/YcfC0JES4JRDNxa3APE+eerwk62z+ZYdUM2UiBVFCDmuqLx77
         yjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986451; x=1797591251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=LNEay7J42l+tC/+K2cDS19mK2g68skweKKshlK9rUJrbVqkY8LdhVeaIfORn0bDlgX
         WvbXxvSBUzTopMcekowWBnFoqFZgdM9KLhU1hzGIvhmzR0OMBA37WS9uTAEBhHIm091j
         SboODPATqP7oexn14BpJbkV1/LgmJSWNjbVYrAHeAU+eWa+PQm0rCdIi8N0CMQDQwOvw
         IvZyhgaOYCNp6a5OX0m/BhBR1tf8VQ8DShiF6OYFTq/bYklv1cxr52cddN1e5D379Tso
         DCC6Zb4NSdrsnhIMrX/A6QZBLnwoREV8hVmWazfFSkxTHuz6CoOWd3h0y6bMn1iW6FVM
         2mbA==
X-Forwarded-Encrypted: i=1; AL+hErE7An8ncXQYUFYV3sHvrkVcXLiahSS2i95ns4mDVT9n6voQXM/8YOH5WN8dZWBb1UuM+SyHYo7tv8CBH0Fc@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ2Mqk4JbBmZMV+OLPYCuRV++Ki0ioE3oeWeTJ2m57XzXh3bhx
	CI2KuDIuPmfIF8j0rrBGVlHxNXXbUxh4DeSiYLHwn6AtYvm54MpKW0z8wobwnNpn9BM9OL2geDS
	ULwiTvOUDAGXhlU34CsW171jYfxO/THxR9MkwEVQG6r1EGUfwPevQ7kI+wHOYbn96uLZW
X-Gm-Gg: AZFdTZc14OTAzHOW+J1OKYRARo7wvBMWmNiNAizuaFnPXhXkY+tfPddclqK3Lm+Dbi9
	mUG0s2CHJKcoHUU9mvCfOsS6TBcOGwBMc1AVABX5yTRI760r1fVRicKa47ahg7odqvfezCKHAbG
	+dlfrQzw3CQWXS1Khjmx843fI7ICgNdw7+DeSpy1rrbKD0pELJozdakHh6HmDoI1hDlpHMmH1gR
	u43CvBBlxpVs4VNP4r0zuhlvhG2cIqf7jDBqJhmg0PoOcJufrDM8XmQ0wOpzgsIggvdP/7YAO1x
	ZRGK3PIBeb0MwgTBLEKTaBS34yebHMWqZuHdrI21/+tFHBwo2yOUxjprb0beq/jDC/mZappHJs2
	Kqi8zyMfjoejkmomgUHL4DAmuvpt77Bzrzdy694zyxmN07DuzbZDbt7w38RKUlspWgwgpAPQpaA
	g=
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736075a91.25.1796986451141;
        Fri, 11 Dec 2026 02:54:11 -0800 (PST)
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736058a91.25.1796986450676;
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:45 +0530
Subject: [PATCH v5 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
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
Message-Id: <20261211-nord-drv-dt-v5-1-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=wyHN32OxiJFW9qc2FhCg9yD0JZVS04cib3/J63OZDhCC8f8ViFp8dKNqExh481k4+ypzJppT5
 VMO5JOG/RzBAcL8T2QIJ7nt1hG2LVWrqVobf4s3sEV7N4NHriJGV0oP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXw7WInqrL76fB
 yg3UuOp+1wX3N/Oh/QUmnexf3/SJ+MzmC0sc/UbE5oOuncPHqZTM+ybWJMpfV3WBUV/gKCyHCae
 qSrwYAc3CYXGY53JFk/CEsfJQdnpohU1u9rc+AtF9wUueDd3ecOIAQT0r6vMez6xCcP+mzBsC9N
 whaHfl1qo3uWxcetRGI2+KYW9spI40mGVKwwiv2CcmCBbvvdHammBYla6MKLwerXwh6HD/z71/n
 taiEBQzG1C6Aevz0tvTP9hxrwPQP93Xh/Pcq8UgQZI5wzSZsNyy6X18295TvNK4D2jJfwcVwAef
 pBpa1+xXklZ7DNnmWuUUKzJz0GqtoOn7WP3B8ErV9mQqpBQNhDgzM1w93nk94he34+GFjR+TMcW
 sOM4CNkzfWvLOGC3/wh0TB+aVfxsqSmcksWsSvpeW6AoFGhUn2SUfVufshs9hxOFbiKcJVu/9pO
 GgWiDg8aDY6jq6Q5dWA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd654 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: T4eEPrHic7tIbkq7U9Svo1VNpGHyotQd
X-Proofpoint-GUID: T4eEPrHic7tIbkq7U9Svo1VNpGHyotQd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX8mR678y+45BI
 kCKBvN7gxvSZCuag5QNgWLONab8C8ul1hquMKDL19lvGiu9feluubZrbfa/T0FIAwkoSwq714Pz
 040ZE11mQjXbS29FeUQt44CzE5PonwA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

