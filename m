Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635193;
	b=G/sCJkhqRuIWvvdwQmF1ic5dEH1y+ebU5RYbk8Apb/L9FmcVuKg0K5ze807ZcZk7zZyp
	 i8v/j42qyPj1gzgpZ7OXBnseVqKgOzE5+sorN65R09DgZIaRV+b7f4rVsJP6H7/lyM7YY
	 Eha0OI4K+TU+OkaS33zw4IQRMZ1Ai5N+3smnbKKhFKYun07ZDW86w/edncR06VqfEDuGE
	 Ta9LkfGtuNsDXGyDfoE8teVufwn0idGbNmLMze27QXebb/gkKievEeCpRny9ocvaNbWKk
	 0wqfsYixCTjhEyixnGvuhjYv5zJL9UHdxFvpd8LK8x8EEqmiD5dBzLqWxhxJ78j9BoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
	b=BYwH2iPnN0NzsLwU+PGfAwGZqlMeIqPfxr78TQvEXmoMnBECvyu/ZljEaYN3gloM5H7I
	 0YLw57zT3ThJqe8OsAwyV6zn+bZOGopAJZhuW7v7z65wT5rqy5OaZobx2w8ih1w+1LicE
	 B1oSSpF9dplu7LXi/Exi70qCx/59DX0JmdCC/zspiJ0Vwr+5wG6utjRwtTFCa393P3L/r
	 ImozzPmGH5WZ0cVBChyRoAcuMQiR9Eekgzi7AprHB1IW0+s5fUI+u32oByjTIpdQewHle
	 3REKQtaG787gxJKZz5tMbPsCep+Wi6GouGjz2OAEA5BX3/Dh3TkJt37dGO4CZMaruZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CbrRv/ws";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D1E7606A69F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D1E7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx3HzAw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbrRv/ws
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXOc331598
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=; b=nx3HzAw7eHxo4yl1
	PSRjbetpiiNT3y4DGQ2uiz1zDYNrrX2k7D/UssYc7OheY8ZH/m4XomanBrfyNJs0
	UyRAS2+m9mOXGqJGJdAHWm9ORG83o+HhfYGObereVHT7ONfbQ6eo5qD1L6AdmRZI
	3h4qCdNyre8UzH8/99ZuSVJ+sWQj14PC/SCV+Ma73xFA93gnZ++cdj2XzEGriLbI
	WFH5ZRgzh5sgNXcDjypxhTDIBRAi9CcRvGdj3Mhk617BeTg42VM84DSehAwqnHVQ
	0v9yUglyjHee3R9uxhWF1rTXvJqkWZ0fDXplP9hWEdUtvc4S0Ukjc11vC6If49r7
	Pko7AA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:32 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a18605734cso388999241.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635192; x=1798239992; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=CbrRv/ws+mP0aqTZglFw78iV1GmQOxx76Bgwl2Q3djnH+SLbSdQw5sz6kZNEG9tImi
         eEexy90U2SI3pmnHaQgCUT+Z/OngktMmRnViQGKpRpxX18z0gw2+Jc9b69nPsuLuhAEn
         cw9lf9oRdYp5nkcgaIugti86HcmSPem4n9inVtCOyT7NZEWEbqlXe96WWCm7BW6m0gAl
         NXKYqz/LHKlLRVGdBH+tMYmuCuUbcDuDfUwSNNC1ybUmFuCUC6zprwg7VXV1qX291gso
         3WVXtVHoDVKvKTyQNWRhUjdMjpQEcAIlLgcWxGXdRPfB7NhE9GTO8VPHuMXbgtPeMxAA
         DLNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635192; x=1798239992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kd3q4jKq1+Cksz8IIL4ifS5RfIKoG+sNyQ22kdzG6ok=;
        b=N7Em4V4p7Nvji2p+tPDDhgvohgMJl0DV6MOhOdZaUrfcrWHwxQOqUSpc5NO/xH8DZ1
         ySnqL0jja/xCAz8uyx47GXKM8IccNUXA5WmKVe/FTzEFnvVWZjKfk0OHTXNy4A3L4XnX
         uxXDB1veo4gn6P1FKQ4LC7+bf6p3XVqcoNhGPWysneIrfgfY2ZPjxXufsIF1TMEN+sat
         wh+uYm/JpVZ9lXZiKe4N+ck3/jvJOI7vPsgDDz53sThoCTUK2YNdv7xFA5vx7PR/5qdT
         vd0NoaI7RHjii+RbIkh2JjM0NuoKaBWERoBjldMbuU0caMNbNcsBkN3rsNITtlI57oIV
         c6Gg==
X-Gm-Message-State: AB4q+uF4V8g3y0rNSEahD4F8hUI6+f0PhibOv3MJYnUmW14QxRnPXrUe
	PZULqWA8DNYFQW8I9Ca9peBf/b9kGAK7o81LTT1u23QvP/eLM9FD3OiZ0ZbQHjMwqgz7crMuC5d
	lbKbcCtNmYhC7W1H1/dl5mMnVccpUSuPheVXn+VjAVjQK8BjxqYYmKzmXbtmZAPmj4bFo
X-Gm-Gg: AZFdTZfI4Bqm6lh2oX+2L7kAPQptnEMF75M+ttXKelZGtqcielq1EiSGUgZRtjWMRfB
	chbtQ6XTQwuHlnJ31SSq8aALYj/e3tKQZYP+cXPiIxTHYKpTBHvf4+4QiBeVWBpjOU2dd5iKArV
	tDYXV+ETiyQKhrMqdrpE3QyEZRGHXTUdoxPsmV3kPez2BsHarJbhZUmyAcbXnh+cTw0t/zx8azA
	m6XE4QhmSl598U9J8SvUPqCAStGHhjMfvEwbBHadBlZ0BxQPhD5mk11z54xx6OBOeQi2TEGM3+t
	fXDjZR4VrKEo+HcYOhzMmV2OX3tEvSTK0pj5ZN+yBxIabrx4BrQ/wxuWyxF6uWzGogSkuouySft
	x9SZoyraMRdQHueUaggHg+yX7CxOY+tY27TgynLAPWfYuUz1ACZNuxvVZRACtxoE5xo63ciM/DO
	yszvBY01J0irANBnZZiDYHPkqEpqv/WCzrM/c6/szr8rAUnIONjXKykI1dAR716rZTj2QgzL48
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57973137.22.1797635191818;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
X-Received: by 2002:a05:6102:390d:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd908bd443mr57925137.22.1797635191320;
        Fri, 18 Dec 2026 15:06:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:56 +0200
Subject: [PATCH v16 12/70] dt-bindings: clock: qcom,msm8996-cbf: describe
 the CPR power domain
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
Message-Id: <20261219-cpr3-gfx-v16-12-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1206;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=noFFIJ9QEE8FGik5e+wKffVelwJJRqsXdZFz4EQLsSk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwj3T00csQDrgUg/tzHMo9Vx79sfqFseuz9m
 fl34/DUKkyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1df4CACeEJmLg6aZ3x7WD3GFj9Tbwr7f+jfhQL7mpG45vL36O51tgRkL7XU3JPrg0z8IGcypz+W
 q83lwzHJkWSGKgTS/+UrdT5p7sYWJYDS/DGx7k5ZyEXjXiMymMMTdyalkLAC5cqx+LxIvukmz/U
 P6Pc9KE8uKwcRr+CSg7yJ0fIX60NWpQ3mTwQxPaeAt5DSsfkW19xyzmqXj/TFxGo1zKZTsLbaDP
 JyA3WVSNK8Qi8Ew67m8Iu2bWONCCPAo1++glOkD0tNv9MTVKFPCuGXZ3xw2nHYs/WsnWdMt7EpO
 aUNkJZS/njhk+hvswrAItmaO9XBPgJd1SsLE7CS9oYcPZJNe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: adWDzBlsx3Q_U3HLTGTjeouGipcElBKg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1G8tn9xncMnP
 ZDBw+/Fn4SjSg5vx7BVNvMsUJrKAT1OT5e74PQXIb+AxwKJwiXAWVr7p40CZkIGBDNHtyeSnjxY
 zHyX6/kZMni3exma23Lm7nXZf8SEw2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4iN6Z+gLXejy
 kI8XQ1jl0etaMrSkoxXUKpuchUD2OAXhdFwnhxHEQAiDR/lBU7+P6aatE1rPcKdgrFpDUfb4BCS
 Z4gOm3A8zrdKk3o02Z9falaQCyqkn4rre/7RIwRSS4+5nvZXmkItgeMGdgHX2yopxahE1dn/SIG
 Vl6FuAz3fDMb49OE9e9RcM0INvv5wV83B9smjDYo59tffRD/JUTZnLQSu2F1gQwQAzkCANASGmd
 +55rsu1anpdw2JttXbLGTwkyyYfRSJFwPFZfCWcjFeOpYXCakZNz/583gKskKX5xnedRB0Tywst
 QxPkTaN/CvF2tYKe5h183fHt6FO5+rDn8+DCI23IRgZ2mKfi0Oc45hTTbJKyJDNmDiFJVTycqi/
 JjuhKLCcV/sczANVExjDa3FWXHSEKczqj8VHVLwKr9Hk4x0ZlUgXNnIrKGxOP3v9uGi380bwbVC
 gq221AJ7z2xY3RwprXw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc78 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=3c_CfuSFmBJ1uGK0ELwA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: adWDzBlsx3Q_U3HLTGTjeouGipcElBKg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

The CPU bus fabric runs from the CPU rail, whose level the CPU CPR sets
for the fabric rate.

Allow the CBF to reference its CPR domain, an OPP table mapping the
fabric rates to CPR levels, and the speed bin fuse selecting which of
those rates the part supports.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,msm8996-cbf.yaml         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
index 0dfbd8c4d465..09db7bed59c1 100644
--- a/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,msm8996-cbf.yaml
@@ -33,6 +33,19 @@ properties:
   '#interconnect-cells':
     const: 1
 
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 1
+    description: CPR domain scaling the CPU rail with the fabric rate
+
+  nvmem-cells:
+    maxItems: 1
+    description: Speed bin fuse selecting the fabric rates of the part
+
 required:
   - compatible
   - reg

-- 
2.47.3

