Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635152;
	b=LDw/Sb1+R0u+/T/Vgcn4HZOoi7APSMCazRY54aVTyb0/Cq4XeMBTGcLYCwftCcFSWHDX
	 rKisHBTIasZSplYKx6dfwRONgUT/se152fGk30x+Ptp+tjYISmQn/Vo5VJxUx3W+c9z4B
	 z3w0YMMSn8PQ70SlLIeMYZuNdTE3uofewG6cuxLTxwidkc7TL7s8m6hsYwufg82UPHfdX
	 GT+0GxRkTCkmQYos7avoprwjNK23SQv8XIvHN77R6mPyn1owrt/ryBv85updF0i9WgAJt
	 oi4gtpZ62LMDz2UtiyBKB7nxIbufhAEfFntWOnDzR6DVZyBpO1FfQP2xUZNa0mg9Dzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
	b=izIo0lkZoiivRH7B7m/Wu5dBBRCcM56t9I4MKL27WUzZu4E3uLN+mTfnM4PGD/zs8Hcu
	 5pi8fnwaVbfpASbqgHNprSPDOPTVLWj0BsgJyMkWu/Rjf4YFJlymmYGxsShzAyfdLsRii
	 wkUTJDVLyY9hekidREIjwDw5OMDvFSlDtAJHiuSBAY3Sj57kof1isb/fczd9o4c3/Kzi9
	 Kx+qvWh8w5mivxD54um6lp4hR5RCORg2v7JS6rHZF4WYRdLuRhVOWMTFCejOMnShB24vq
	 KKVWBTB2z6Z3ucs72BHnCw46iDj8gM9YnPm4x8DlUVMYu2e2av+CtcPqX2wh6Cs4gaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRY0Rsgp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368BE606A695
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368BE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3YTSeZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRY0Rsgp
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJa7ct1558196
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=; b=U3YTSeZqODOZgjGe
	FXzkWpeTm8oX0oJb+VEIFW9DbMVon1gF/628dwlHxlypSN6QUY7EUstb7Oc0Gjxe
	Sv4HqTH/dMFx37BnJR7OblLS1dmsJSpZcJb8gxFSrL5GJhrP0hKhns14sXo0LwYl
	7LqIL9wT7NlzAg4/UtJr3yrtEsfp4MbRPnlUbyjB9efMlesrxapVOoAfsP8uo61D
	q9QD7eUCD2pWa/j+E9Is2HbSDgjOMvO2D96H32LcRQH0iHQoLXAavcqeUi4AOQzH
	zGRBGnU2PGEl2KpBXEAMahOO64qOI6vTaff2styBPNxCtbDuOM3MCakixJ0SH7jN
	xd1NBA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:51 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1942008137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635150; x=1798239950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=CRY0RsgpASMXajOhZtk+5IZTu6HwVAQoCuSRjQIAu1cnoq5Qqni8/vUake0HSwQSMQ
         Q+SFiOIQTEO3ZPwYQHy0HZ9BNM5sOLnZvIgOkagbgGWAn0mmA+0QkL4mVM7wnmcTqybl
         +v5I6Zx8hIZtUJVQXaxaqW0MoTGJjcWTlKIElCaKjUUk4gucu0sKq9j+BWsEhjvT4rzO
         MAmfwdiYYsqg4hfo5n2hsOXQPOK+57zDeEugwO54oe3+Swq8UgiJgEtXgx6fqqmFwRRG
         T/sFkqsNsvpr16UfxXzUAthrTPEJbylUgqS72pyNuTw+XgxN6o4uIzvIETtPkWQTShWk
         Jz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635150; x=1798239950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgHbeWrr2einvJrSkislyS43qvwrVyUreWy/l7NZhMc=;
        b=htHGly+lZSXKB6V48JWnleMIZntijPzOYAjiKxDqu103QFDqZhJ7GbiaOaFt2VaWhs
         y8MmrkHVJ27xPGv3nKxoG0q6LrJgRo7WPYcTtYp1vT0soK2jZg5SXt59hx9dVmvgsK8W
         udXsCSWYo+XdUonUyT7sq6m/Z2vKeDzJJQu/Dtl5n/i9/1zrP6MBZN7bIN+AvpXPXNvI
         +qv9LV7XNy7GMXkE/PCwz5MuWksnn6mX3r7EtSJKzKJ/MTar7dPN3TYlj+/qsmP/vsr4
         0imV2m8UWSTuaKNR8ZXCQXl4Kmmu0pIzAQnMlbDPst+Zd2K411Y9M7DSUrOTr7EDBnRA
         fMHg==
X-Gm-Message-State: AB4q+uG9n6C42oMx+nt4anTksKNT6cLboTQ8mePnPO5YHQDOZS15Iv+m
	Nm26P61Y8W8VvKVAMPQVWAE3zIrw2G2pYTdZkMXkYMZmxUQpE7t14pN/J8z0AQvUzks3/q1Rrqx
	Mxtoe/DJh0x6GZn+Eh2/TShae1Ym5mVEbeUjWnlc8ln7Hi4xuHnsh92PolIGwZO7Bo+7x
X-Gm-Gg: AZFdTZffQBG6ybSKNu9/Gh0NnPi5ohxUxON5AuLA8Mk5LxMlMAUOrmpRG2+53HRf3uz
	KGEL84anYp6dbIgA1T3qhgq9lAo1jKmcgn6Gbsuam9iZl8TcmTR7g7W8xaF1EoXgMGiyeFnjnhL
	YiC4T/tbtDVN99StHaa225rHO2iYtbw6hmvXd0Ift58CoSc6Gpv2xVeVHNuF7M58C9PGdSH+0i4
	jcATeZm0tPt72P8PVm2hGm1KMgo8zqIINticszolwQhjLtyxJJDMFviEXhNPag69hP4R9GB8/bU
	+mTAqBTmZ7Cl+N8j4blZi3V55X1JKJpDAnf/mImkp1m+mmKC8mV+9ZYwTQQmZMWH9Iu01eyYR8G
	Sr9c2MgBLxD81HjcoRa/gICvkpleMzhq2Aqk9jMKNL6Zn6i2JZ/YbIYEyPSPi7R8zkx91wApizJ
	PaWYRPuO7P4ASOZLj8Wq6vBqwKhuM5whZqvpZTu2+wpa3m/I8QKD8m/qIRKc7NdhBlO5GjLsgj
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60238137.20.1797635150272;
        Fri, 18 Dec 2026 15:05:50 -0800 (PST)
X-Received: by 2002:a05:6102:1612:b0:7db:ea6:922f with SMTP id ada2fe7eead31-7dd908e3e7emr60225137.20.1797635149863;
        Fri, 18 Dec 2026 15:05:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:46 +0200
Subject: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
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
Message-Id: <20261219-cpr3-gfx-v16-2-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GXldrBgrRhHiegHNUmeVAT4mV0B/3QlcGu/3jSCI4vI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwe8fYmMfI+ZDtqTOIa8bv4jZTjlDXxOY4z+
 /+aJV8MgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1WVyB/4hzljJBPZRkUJMTwl3Y54H6YMFVpRxmp5VUQGfegsgw6E9Upit0QyBLetS/qeLHo4g0d3
 HEWW8mkH62swUNvgFJJ9tNYGY83KcoV28l0XnoY2C5EjBQALvHuI1Q0an1pGKHanfn8n0M6+JiB
 VLrAPTjfKtHr00KhK4jqOv+irOSqbRpeEY/5M0CYDlB880fqoWQzf/2IS+crw1GXvlnp+i9hY5y
 mYn0OlcDUgnQdU/NLorPChDpeMIjbLGhF08eJqbQajQjgajw5WufivvPVqMiHx0n1fSgcqf3k3M
 uSuPX8spAXeo5Q0VEH3wNX4U/76/D3OKWgb3G1w+uBQYEuoE
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4k40WonhBDir
 iRFsypvWPwCr+yg46mR2+9Je7kQ7ICLPYpamz1ZAti2R/P7/8y1peFkL8cbQ06UpvynvyIMPbhG
 J/BrHLd/TNu/S/ajcmOQ3OCRv8YVEl8=
X-Proofpoint-GUID: Q-7yj8gP4o_wAdueAkA6x0KoObdw0WIU
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc4f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=PToxhg0myYJN1uefbfEA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXyRGB1h607MNN
 QGz5jxxlzM7rXe7K+2Nj7jaMXuKNqTkElVD8CttOYxXSIPWYg+s3WU2j+NqkFJ29EAJOhVixv44
 8WB0rDzq/PcoNWK8cy/Syiyjajd9vHDhCKhlodL+OOLcJUqxa/Or9q51Wv8pYF0WcIASu2Wv+xv
 KP44K1j9YmYxXBq2ZJ9FcPkU0C7Ys5X0cYrs0yDgwTUxBhQyOVqEJX1us7husWUKpKJ8jf3qqY5
 Ws8MuMfLAc9Bhg9rIB4znFL7NoLXIkRcxLDcPC01e+uR/6ixMyZOKoVZexUZjUXM40ifA6lR96P
 mXCb5NJkl4SXA5qx3j0jWnIiFM304vOr+lUu9j4ta0UdQpXOvZVD28pOeb7VIcnBVocq0nFoeDh
 A7lBNsumDzD4FSbOrQgGtGfN90/A4+thxrZx4GWafsAV/5Su88fvtABXxHnF7bgO/ryprABpSJW
 Z604tqNNs+kQ7wrdppw==
X-Proofpoint-ORIG-GUID: Q-7yj8gP4o_wAdueAkA6x0KoObdw0WIU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
whose voltage follows the GPU frequency, scaled by a CPR controller, and
the GPU OPPs also need a level on MX. The binding allows a single power
domain, so the GPU node can describe only GX.

Allow the A508, A509, A512, A530 and A540 to list the GX power domain
together with the CPR performance domain of their rail and the MX
domain, named, and require the names when more than one domain is
listed: the driver looks GX up by name. Keep a single domain for every
other Adreno.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..4142c78d5160 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -96,7 +96,12 @@ properties:
     type: object
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    maxItems: 3
+
+  power-domain-names:
+    minItems: 1
+    maxItems: 3
 
   zap-shader:
     type: object
@@ -297,6 +302,40 @@ allOf:
             - const: core
               description: GPU Core clock
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
+    then:
+      properties:
+        power-domains:
+          minItems: 1
+          items:
+            - description: GX power domain
+            - description: CPR performance domain of the GPU rail
+            - description: MX performance domain
+        power-domain-names:
+          minItems: 1
+          items:
+            - const: gx
+            - const: cpr
+            - const: mx
+      if:
+        properties:
+          power-domains:
+            minItems: 2
+        required:
+          - power-domains
+      then:
+        required:
+          - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
   - if:
       properties:
         compatible:

-- 
2.47.3

