Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599344;
	b=RGd7gEIYl3MWeYPb+uMN9nwqyo5UkUoitVYFowg2B1TyMuy50FpGn4I6SqZmBtUsOu0M
	 NPYjaPHtWUuhHJR3Npt/dY/7GcS0bBDhbDZPCeXxjcleeLP823uR03c/TBdP0dGM5TEzJ
	 V6Gb+NnWmYpkTR6739NVpIFeqAmeiY7DyrZNNN8dfp8yxd6KG7vbtLYt8HyUGY60KL9tw
	 QxOZXqey+Wc+L0t3RGey/NnsBjqvv88eAlgF7WCTZlu5vL5P8oWmsmmiO6FsVH4RZkZUG
	 IwE4tDb3fOSo0LDxaRaMmSfSXVRW57E6LaHN3d98/94kHRw3cp8Q081mXVPPUH9uwsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
	b=VgINH/GugcNAqf8+Z0RDdh0ghZpML1MOGvl1Iwv2YF82btVKPCt7NKsOvG/4mdxV5D5A
	 6Xr2O3bU31Gv7WWvC1p03D5Q8jGFk6T6zwlQB5eigqwhpkSYdcShpE3MNZCEbJt1RktrJ
	 D/GLTgeiMJTaqWNXlWlgw0EQJXOWDnxm2eTSNtpsm/lmqwmPmSGMAojuAqHw2CJbZ1DxT
	 daVO2/dxzqJmEisSwTzpDXTWsu59NRQBc6aH1a3EwadGsw+cmfWF6O2UTEFYgF80aEDpP
	 48ch2X6siV7dPZ2F+LEgDoI4VURk9C/dDglgZxN1347j0q0QOtx28xeS+JcbPirvgdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEYdxBIl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7630F606A6A9
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7630F606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEYdxBIl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICSBRU1633913
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=TTv3PGcAIcxPgFM6
	hJtb5AQIWiquDK0+VnpKhYmUbOsgaosrKkUYD78qxFIEKKNRWtMaG5j2rcMr5cVO
	pmLAgvf9zqnUsTQjXIEutVWYiQEE2eE6ywpZvzT1Ag6Qv7JkDVtZ7kqSCryp/EIl
	veKouwVUbKbGBprso5HDd2OHfXELUciEswBVTXMmfi5HwPLB3JsF74+AdYEpENsI
	dMfLCLziJKai4zUDkbNxvHkUySfzq2zZ+WJLRza6Q2m94shAdsdJ8P5tqbwEZ8/a
	RFR3Xe8nC7cmJYe6iOQfXqoNRqufmq6W4WHCU68Dnp64zAQ6f9xXgUJGycVgOnSv
	jAJ1gg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r5ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:09:03 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso1438618b3a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599343; x=1798204143; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=MEYdxBIln9JiTA+Cu6F/uzSMMwV3vzYsKi9bROVCYzqFPhpBce/j7CbNB2rc9Y77FV
         mTQ7/KolU6Ly/D/0/GIMORejjjgfaRwKR/gpDV8qR74RpSWDLBteMG1761ujvyKbS4kL
         smWVAfvhZFHflhLDc2YFESSnVLOWXNTiwHXN2bfbhDYv/NryMA7lJYAIIFzRJ0DH+L+Y
         K0Q9EESJpJZMhYaaV+nPLKsXKVlSRolc/s+8nY91lZ3cVQf7R4/ArCgJeYoev/DmiqOh
         sOko4E6pi6R/4eOyjUkBChcj0wqa5JUyPbhUuK0ZEUcPB7KfIn83ByjqLWI/fSQttZdw
         6nMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599343; x=1798204143;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=fREErad3Dx5RxuX/Me3DWtBgqG+9QlLgBPEpqtze4aeIHyQc3jKPCVo+RMtM1V0ADV
         rO64WwEuJWlVE0z98CQgV1JrDaoMn1vRCv+VCq3LkzACd/EoVwRGliBXIZQAUpsobUy/
         Cj0G3yztjTzBzQrDGILTkxdCmhhXoWD5c164tq31IQLhQiAQOjTeFLtJKEbu9RirnbtP
         SV2kr1+g1OthYFRKhfpyc4Loe9TscTk6LKdzZyD5M9cBliGFIoclV+1d479nTWTN9STL
         dyxOc1zXjPs5P00WNv2idAPfK0Rj7iwnU4fkIbIYDD1M7iEJ1yXhBSxasitFip56flQN
         We1Q==
X-Forwarded-Encrypted: i=1; AL+hErGawaDxjnmDn5+Y2hcqon7enAKeevAmCFC8AgsOZvytI5S0Hhn0c76c/wOHAis87bqlQRct09ihPFo1YFPl@vger.kernel.org
X-Gm-Message-State: AB4q+uFMKBn9ys2Bu4dcQYGWhN6sQIPnt7U1jy8ivu7H7NbIEf0g8Ego
	N7ggBobRMFFssKKi/NCScjvpm7EzDqG3NSFLBO/25OtY5EqRtraX+rIghaHiqBtTuI+KvjSMb2K
	p2gmQR7u/3sfDfZ12/n9taWbuyzpUsprofactwe1oqqBbw9zWH1lBvO4JUFgb4Rgen+HP
X-Gm-Gg: AZFdTZfY8nso0L+76GEyS7OQscsincR7SUx0lwRoGscUkCzsQ8sXX10KmAeD4U5i9ww
	xaS5SZk8qDy3Bt0FnHDOMhR3KSQsvHW9CTpDo5eY9FL4fWmXMAYrDbX8DfUwYwqr7DstuB+HYug
	2jzP/hhFnnr8xYBTvayG+orY6taH06zsg4JSUPqCBURGaPtPkQ/hiZ0MeJKySBmtw/vdsor+duE
	IOOJzw6gEfI8ZNZoayy60MBIoE7h7NPL3tw42n21b2+c0YNCnWGRoMRqoZ8UcI80iprxVdUavQz
	cCdtu+NliJTWCt6q4nE3VJZ9hHRPnz8Ro8Ba9dhkfbfFN2YTnlJC5NWKb8tU4oX4/1vqL0YzI+H
	CG1p5HITqSH+LIG21AMgrEx1keMEDSWJIdXaCENzmWC6kCB++99qT3XiMeb2CyhamC7uDvzG7Ii
	90mUX1vPFNHbw=
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690486b3a.18.1797599343225;
        Fri, 18 Dec 2026 05:09:03 -0800 (PST)
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690446b3a.18.1797599342712;
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:33 +0530
Subject: [PATCH v7 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261218-nord-drv-dt-v7-2-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=ktYvlONEOnHJekbw6eL2Dv+2Xr7L3NK4AhFLqU800fYxCCmJZCheKst5E/jMPXJ87FSm27prY
 GqurG3GcY1tDwPxVx5cbYhAy9HlGuJi2vDrISAB23Lax4N4qn7ID1LQ
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: chiUzE57lmeFWQmNhQM_nzoVcGR5X59W
X-Proofpoint-GUID: chiUzE57lmeFWQmNhQM_nzoVcGR5X59W
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25306f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX5sCslKlNEAo7
 JXorJgrZyvQ3TcYlo4CKmJf2jJyEfXywRhvXfev6zf/utLI5hFWsPEksMNTeCDW2cm3D5+qVtdF
 bfEfKEXe94EtjcuA1GlusKFrwPAYELBa+WLBwhWk68gVDe86bgAE1guoOIEM/aoG03i9jBXEKrT
 P51GOBFsBSX9mdKhOLkc2gaq5m9L5NOo5qstiWC6XawSN6H8mT16g5a8h6MhvQ0XDWx82JJYyhP
 7HMrPDqQmHV+3fkbO72tqyG3ZZWCf/mYjLahr7koLSzMavfdIh9xt/3tX5OLJkVUJkktEBoUEhf
 CM9Vw+fZDQ5+sLZOpLPmfo2olZk8/Ul9xmGVDoopbnkAQdCPetQgnuiXmsDLS5PR/RbJiWCxLHi
 V39cpFUGISl0Nyqz/TGb4gqM/06twxTzAZnPXjmN5tcqZ1E5QMKHgNTG71oC5ojnQdf1my9/o7J
 ErqSm5JdMIDVjIUjA4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXwAAsyTMO5ChZ
 oP4nlycpm5vrPz6wG54Xxs+epyWUN5YTyt4e18r7G3upwoATHXuA1TqRwF9QluJX7POXcKuMnbI
 5VF3lrK4ZbUNEJPncTZlKcRws84H9ZU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

