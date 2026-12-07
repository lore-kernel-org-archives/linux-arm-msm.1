Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619652;
	b=ttLcdTu0RoyiuUjJd2XTcgnbeASkRuPrVnWOA6x9njwur7dwzWMPxUjBbIbbpP0o+D9X
	 sAyESvEUhkydVQp+di9C8igiD/JofR0d9ZI0cFkbdqSTxwRv3mbDkJoWs7wkNxXnqKuN2
	 H7wpMUyj84wW1f/7PGre4J8AZPsG6QlFdqP+waALZZJBUgBYc5ZqhpOtzxCiQu/F9CHMW
	 BZ6LUTAWymeoK/PJVsdK1y2okOc6yZV6CEaIl4+pTlps3vcCQOcE8ef6gDWCRI4PAdrtD
	 5c7d74mqVkfCj5pof9FPDDcY/ZfiGRHY0jzau90sf+HkvV44PE+sEOuCin3RSEJE2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619652;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
	b=c0ESnqKhcaMf3mdEaB9FCJmERhbJpoOLsV7dYkBXKK5smV8nqSgwbCMBf93tzCn6+zSz
	 aXjbrpZSa6bRNgzE9PATYV/rYmmBrhhkAGvUiDIuav141mz9a6bEm/9WUEEk4eBcVNKpp
	 Ytv2S3hAsxZB6J5XUwe6ZW85eMf45ttzD1kAvnpKdGvcmOh4Pd6zHvUqGUcbRO+tSK00v
	 BTOZs7I1f7JjGV7J/X5MoPqbNYyozrQjuwzvfe6mI9K1C0kjClM47ML/M8ohBMf/PyxDu
	 rBxHXi15P16NI/G4vS6bv4I5s9gtC43R4sph0/hn89djVoZcaWSXrOFRFkJughtlV+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AF3rC3Hk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQAG1LOo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B693606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 05:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B693606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AF3rC3Hk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQAG1LOo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746WU24167229
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 05:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=; b=AF3rC3HkUt5oNnkK
	WsQvOR0nTZKnaAB3ahVey/vnrBdoK1co9IMBD0Hp0k3fbJ0eRKc6fHuvUF9b0Pzx
	0Dh+yTVwCutZGnLotCn0RD5z0d47uvkioMog5e63a6cN7au0bdObwIrB6moyvHEW
	MMPQ6fSKBBlAwrDu0oeMhUIWe71WOp73F/YcTGuqAZrkzKE+VsoGphqGS2viMwVq
	bknpuwyPX/LipSY6tahOoV8zWTdw/r2THUBLnV0TSIz1H9p3RhBwrIJcyjbu9Pw4
	V/DzYZ4i9u2a++XgaairPUVQOBdopuuVE+gQdCFRzvxHccxBepXRGdhUszpqaF2E
	GCI/+A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5gjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:00:51 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0651873abso27044285ad.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 21:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619650; x=1797224450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
        b=MQAG1LOo0Vjb/SEiNm+P5dzM+7e5ZxzMqDtkBL6OnReHP6WmujbNS2ZIZP+pdo4bGa
         jPvJVNHXV8aBxxh4Pq61b13jkBtYNiMhLIlqLwVTxwRbC0CmCS30MtXlKfBJJQPWlYAq
         w4PkWTF3pJB1IuzXdypZW9vOQHUV4ncvaHWLljF004MrvAM/kQOabJ7nweQqO58xVjFB
         IpYaKEyDctgrbJ0Vndn5EFf+GznXPOptRSEr0CUAJyib70AQJsuNBIIMVRrKbCu8Y3iF
         R8jesiPvV4X7FCIaaJfAi6gi0URLONhX8TV4WqVai/h1IY6x5lZVIeVENctGXfnTEXGz
         76cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619650; x=1797224450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
        b=hFknT+qg8hk0YDaYj+JMX2Y+5awf2Gotk4ftwISKo41rKsebKJHFzV0lw+AIxv7lAF
         blXAof2SUpyAXH4aw5W6UkUksVCFtU8WjDOuObBUicwm2EQ4vcg71EfXgE2nk48OCLlp
         i+QadaezUe1Lc4i8o5YQqtzgpi1uDbMpfFXY797snEPr+tiej27INJjxzy7g8XCYY7u6
         Gx8/nXwhvY434XJLimMf7yhrWHJsWiOsPVR7N7PZ8dtY9tvjK2fGWAfEXkpSgQHD0r7E
         2PlbV/VT99cCzY/KhQwOZESTZHkXgCzb+dBG7wVk+v1NvyE6cEyzULYfCd1/aBZmuenV
         77xw==
X-Forwarded-Encrypted: i=1; AL+hErEOLD5bBFAhHkkPoGNUwJwmPXEsIPkXEPgFbNH6s6Qs7OfT0teYdPIHuHNbZre5+CV3omB/jWIQF9kHldO5@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ9i7RihpOwdl7XeeQek+g6YlwRLWYmxKUTP16r1nS75ck3TMk
	7OACN4GsKjoBw4rrQPBaNQDt4QTPLIMY68hGb2Y0nPh4J2xAPowo55oLlQeS2RIFSCihGi9mHOI
	JYKmLboCPb5aA/eE/JHfalKmYBm6v6nv2D14hzU097Pwc/pJFSd1xvz0+YSeC7clvF2xz
X-Gm-Gg: AZFdTZesJ0jh6eseo71gTcE5/ZNZKFJ7LGSXOFdznkzsn6joBiIaWIYC7vzYCzIl7Rh
	fxsdhIMqiF0sVqK3ZAqYlX4jvooSVHu57XSgHUwnKmuBtn7ldQxkpdFPIrqCR+2YlnLq7T2QP9s
	yKO8RuRTmnO50IOXrREbWigk+/T3PTK11LPvDlqzTvSblJQxJQcfO+rhKojsAFlJicJLlsHFOCa
	5NwsWL6OQmtTjUeVSG7GHl/B/zjQ913PXGN5FGYoPmujPPnVcGQhZBEgJvXflrWhSsGP2R3xFfX
	4QzA5EmSF5Bxvr7f4m8Tiwr+KZu8bB8XBmxx8RmeKti2BrrvPNlpaRBc1Ur/Do7sJt4awSt1Jdz
	esfp9SwpoJBruf5nMLQ5cJ+KMqySEqNWKrIB5aD90jAKWGOG5KQjFJ2fqGiYI7LMeWC5oEykF8z
	zFpfbX7mZfFJz6MntDV5/Zq0NBZpv6
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f1ba133c08mr85423925ad.39.1796619650050;
        Sun, 06 Dec 2026 21:00:50 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f1ba133c08mr85423505ad.39.1796619649576;
        Sun, 06 Dec 2026 21:00:49 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c6bsm42338595ad.70.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:19 +0100
Subject: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza
 HDMI PHY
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=y79C4ypTBWYTAsotqihzWCPNqp3qFGuIsghQpGzfbiY=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1qDXs747TW/OWY99dMQAMuSg9hbYMEa0fIa
 u25PyHjdiSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9agAKCRDBN2bmhouD
 12vMD/9Tbcp5JSGoZlUvyANR8vmjqXVY8T8toob2A/boHL6+GYBj5XCtZ0BX8izNS2CG9QCczBJ
 lfI41trqNo8Yg/RUhBp3UpXAnuo0iDt2CZvg7W26LWWDYEdzuGUqBYmnEcDXYKYjCEnvlrFQnmW
 UK3fZ5eIXXirZcPJeJUmB41EeT2g3VsCgQ6S3h/gPRAAXHhewDJ2BqTbPiGJgSyJ3sWS8PwuhKQ
 1Txx24yRf5dKxjG/wl6mhPzmDJfWVu76Gw/+A5E2/5IY2gdmajsrUWRnTZYcTonrUUzC8MEPH6V
 AWCXfr79mVBCTbs6uKcb4vGJKagYUccZ4GsOO2sDoN+y9lGw0jrpV2hiytmBsNL1SLTY5ZU1BQ9
 PH1ER3QAwfBP8n1qsEaRjVvJG8/DWvxcnb6aW1XN3C5MOeLp+SYy7sntOkp/vfLYi+ytYlOyh4M
 KjzPJwHTWQwgeHNN/iA5iYx6Nl547+WD5sNYztvZmUMEpZVujNE1NyY9CLDN8TQ/a9YHmSHID5D
 Yrhu4i+WYhKUSGvxOcVHvhFerqwnJB2ebSombCQivxjqixtCe+UdETTEnNz0Pm2zZRKT7poHaTG
 F0ZTa8uv8o4rIYTxPd37jieDIwJeHMeFfoY7ZYmxN36JiirAe68A7ybCWESMHJILfIponSwq9iI
 qdie7abQi50Ymmw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: I5j2DkkrnIdOxKIyploJkPnRUL1UnZ_a
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b163d83 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=m4uPUOG36isBoBWOdqQA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXx/FXGyO+BSa8
 0KmVgwh8anmiP0T9Aq4aCkodAfF2MOar8yvJ3Vpw2GKY18+MpWTphTir4wesW0GrfFKKM6gzARv
 4PdLu+WBsdZgFlKH3fe798ECVu+SyZRW6AoBU9G0BSTU+6X3Q90q60ZL3h9SOpfrhLYpXs1z4Xv
 Uusz6xWaNMi5RPvSRG3rVTna1qvrFhV6847Z3VsGu9CR5ahZp2WeeVOOEsKIaS63T1VELEwOeSf
 uo3AR7aAh2enNZqlmnYMJ+sQFTEECP9bbMM4Kl7RtOUCeNU3zZqKpSd6sCXy1ZsqDrLjXN57JaY
 81iXwf9u9QYzCugRr/kEuZwOR3FQ0CTobtLK2swmX7eg2s4kcbZ4Ez4jP4a5pR8lZaroKrMX7NE
 ql7IG2mwfGqjT02QbLdVkJpJwLl69QRGJn03ixoZ48UCOxG3oKWr86da6rSJ2dWcmsXdsQiukhu
 66mMI4P2lI9BnnbjdKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfXzATH7DSwJUX1
 vyzmCnYtlOXTrQ+bqwcEgvm3jES79UaDGTWILqsM5AYaJaDt9BPJIua3sUXoV6BFv3hLt40Titz
 KKhSMW2ArRnt/PB1nd0NjZBaD+iwmK8=
X-Proofpoint-GUID: I5j2DkkrnIdOxKIyploJkPnRUL1UnZ_a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
variants with HDMI support, thus no compatibility is expressed.  There
is no documentation, except register list and register programming
sequence, and downstream sources do not point to any supplies.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..1d6dc5b2609d
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+
+$id: http://devicetree.org/schemas/phy/qcom,eliza-hdmi-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Eliza SoC HDMI phy (Synopsys)
+
+maintainers:
+  - Rob Clark <robdclark@gmail.com>
+  - Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
+
+properties:
+  compatible:
+    enum:
+      - qcom,eliza-hdmi-phy
+
+  reg:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 0
+
+  clocks:
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: iface
+      - const: ref
+      - const: xo
+
+  power-domains:
+    maxItems: 1
+
+  '#phy-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+  - '#phy-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,eliza-dispcc.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    phy@aea1000 {
+        compatible = "qcom,eliza-hdmi-phy";
+        reg = <0x0aea1000 0x1000>;
+
+        #clock-cells = <0>;
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #phy-cells = <0>;
+
+        power-domains = <&rpmhpd RPMHPD_CX>;
+    };

-- 
2.53.0

