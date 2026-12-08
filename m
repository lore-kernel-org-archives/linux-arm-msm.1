Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728049;
	b=Wv+C+2ykD2/l1L7rrR7F4goqnFSlBFTeSrNkfJmYIVjjq0lYrQX4CkC+fgEZ5DSkHcIm
	 hIb9bEE2FQSQksQF73sFdKbA7lRfRPxLSngz4lgVU04zT2wth8opkX73OEgKXimMPOvhX
	 7nmVGJHhC7BhHL7astiG/NzBgtwClA9K9F1EZXY98Q/v2M+9+mw5yc8aGuQqi3kilQ37k
	 X974DRmLos+cRV7bnxbG0kPSNU2zUPS+iz5LYEBl4TCekoyinjIRT3nbXo1/nPZNbLtIE
	 Y3oWqWGlQY/fnYc7/4ZXvSCa5a4y9JMFYDP4Iokmt1dihdVOd6D8+OIXwS7nBkeAdRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
	b=zK+HAeaQBRcqJjXH/DtNdo4hdM39wNRIce8Y/hoBVOjmTpzrSJPGD7Jn2eiQgyNVgdYi
	 Rx4ECJQDoJMCaTTm0R4WxfcZ0Dtj4ErdiiXALe1oI+FBa+YsVKDarkT9Z80EexoksglR7
	 lHfNYbEAy5AArZ+7iK2EvZADMZDQ4M6EI5L8ih/YMIRl47FsY0IPLxF5yxV2PEgm1CVfD
	 5rq8TwFOPJifMTf5RMVvnwTs8HKUtfbD+ImYMgmf3gVmIWX/LsPGetHDbDye20rtUKcyy
	 mvYZkQFSo4YLSjfs0KntuqOZs1O54fL1d2N5FRFjvTJALcbN4c4zN1yblM17drawqSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTm1VWfW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEJMEQDE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E21E6606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E21E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTm1VWfW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEJMEQDE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88R05V2100389
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=; b=fTm1VWfW94FZNpq7
	5aQoN/QBg+1+GRT/Q+iNBdF5Q8JyN1ohkXvtFMyzfpdbsu+cBiRXcRq5cOtLqy1Y
	NYiEo7XA/6ZmygLN34/pjmjLLV+9oJ78E3+WqIbooiCfFjWKhrnZ1reB1NMpBuLS
	QyFdhPiQ8NCgLl8Bim5c3s6L4J6w5kmqmAxxXrMk7WUhEUkO6hfDrGPfbHDjMa4n
	VIKUgz6PlQw5FWN1Kqb5/bkLLewue6/l3LaTB/spoBDIW9+KRrzY4EpThCdDtlKK
	95L5+leEhgB/Z4vSuJfMvHTuyXue/4qNjlyMolshuM3Ez7Ar740TXIHJyNWsO4Q7
	okKwBw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj48-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so768697185a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728047; x=1797332847; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
        b=iEJMEQDEHj7B8cAvd7i28ww3hWz0j60/Q0LaGGvoTSFRUl3FwSrhOR9r1Ti2RVUlf7
         sq3E5790NX35PaSaABbge7J9l7w01mVVksvmuOzZS9IZJRhqte4FUR14pRmtJepKR2R5
         x5jzgRxAIxMl8RECnofExVxiijXYO7JdZDA0MwGmD/gMUgClsVZ8LX6tW33lQ++QZNUs
         6w7XbGdFwSGUpoFpzfiLOYpLs+Tp95crleN0vzbbuuy07zaWhzxReL0gkpMbKNBcK4I8
         Hbo+fTAuivls9go4/p5+TD/ewhAAXnRrkQG6/pZppCAKRLbwocpSQDdjoacOIyGL4ewz
         RqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728047; x=1797332847;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
        b=S5UGgEZfXvrcvh2eQE93qrVhyvUFZBSwgkyjkH2geOTqBCZ/4Oi2wHqhMgck6A4YGl
         2qcV4jAllIdqs6eDnYQyoKHaXEJuvoYh4rADhwtAWYsB4dlK6egrkQQHZr0Lci+3g7Yn
         C5ECFMqMi6CotCtuvVNCxnJV+ZACphiMgN4QZBBeTcKrouJBdMXdrMjrr/MeIVRBzmfk
         SCJItzf4FraLPHAY/3lq/Qg1ODb9O6oBu30l/EAkPRbBueke68qHRWy1Wj2c8QWshj00
         2z1jMTI4OC6QvEZ9i9l1bQVEE+u0+Mryxw9GzdI3BRo8I8rScQlZ06StCVRu8RcNNFnp
         shJg==
X-Gm-Message-State: APuU4Z+ab+nifLebWwyPMV0+9oFaABNNdjUAvkG6cBTtGBjKI+uT/sm5
	mK3voiEEmU3GrHzrqlk0YlUauAoOshTKWqEOhnJvD4kKTDcVNMRe0ghEEDJTbL9dEJMXHtp/HV5
	XK/DPBM9WupJ3fyJGUY3GM3rnhett6g6cn6+z8t4W7McXm56RAu/egW7RI/4zk469H3vD
X-Gm-Gg: AZFdTZcRLwlBNQkeDpzNCh3d4/OtOCFMq3Ppn4mWej3iKrafPpr9nK8DBuXRxdMLVDF
	M0XOhBw8u4/XJpfMdItJxeYcUGsZlznoZfIHGaGH99n5TJVgppDpogELhD6ZJSB5PT2BFP097Q9
	lOeGmiQCOeqMg4wUjDicbSYhif865HkrIpucoeNWgiSSoyRNm/Tibb6d5qmejcCmJKt31obUi78
	wG8vaR4KYRyaAqbGTPgvAB9CYTqDtBDJdPI82x3M1xVXbsJmbx2eDDMgijifOpZH8PiPK9qdyYt
	FL/QkvFA69rG1eMgxPZZ9pLlmnB7Sjb2O7MhKsY1bbeBhhO8Ht+EXSiUrYq5bTW8tYKVhNMwiMd
	ek3rP0hqxExzwgC/XyeD9tghZ261jNYYi71lte+u+7u+FM87cMgykA2x5JHUlszoK7jfqgejqai
	la4g/nbfi1BSsDoZcMrJxBWSLMzfvdfSsvg2Y6
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2071877385a.24.1796728047344;
        Tue, 08 Dec 2026 03:07:27 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2071873785a.24.1796728046778;
        Tue, 08 Dec 2026 03:07:26 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:26 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:44 +0800
Subject: [PATCH v10 20/31] drm/bridge_connector: avoid detect-based HPD
 notifications for DisplayPort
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
Message-Id: <20261208-msm-dp-mst-v10-20-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1626;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=HJBJMFbxmaK84GQc2GjYqTBTu1O4XjsZ+qruyYOvmEQ=;
 b=SdIKVRkT2VTtXkfiST6yuIO5KjZCGZSRbzTTRn1nUXXYk9wvu9SfOAxICd8CKRoYCmE/oAVFp
 Qw7ApQdWnTDDE+xPT3vC7fjUXgSXctqDp8sQiM40njHy2sj0IZW2QpL
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9aOuuH4OmJxM
 R+qcFBjK9xD+2mSTOdA/kXVDbaPgTvqvoP+JM7XFJZxGUgwfqVBKWkcU3YsaWYrnFM+4Sh2sG6d
 DcPYeuSULeNAU7BF2PDjgJrNSUlR6O8=
X-Proofpoint-ORIG-GUID: DnEhihEi_CS9NMldJnVcYnG6kGd9Ijmo
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e4f0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=c5AeteMbgwRpADRefSEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: DnEhihEi_CS9NMldJnVcYnG6kGd9Ijmo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/jvtG2pu6CHi
 XfOjN44xVMGQf6PR5pgX9Qp6/dLILFdGqW8eF25MFQcD19z1WmAD/KryM254u1UNKbMyXC8q9ej
 dQQgiz09EFtHQTJEsMoKtlloYb23BZ5hKNOHXESi2YnR5Eo3pKiVHgTilbX94SIke22RpChGUwt
 3xxND/nhrZVVfbKavkjdikGqBqYo29C7BQzp6gdN3ymv60qAXvDc6W568L1imZsy5c8Y2uBZ6Hp
 6d4Y3/wrKtzgTDAVNMvmMod2doaJr2s1bQv3vYnwWP6zTS75Jz1AnQ8hpXBT12UZaQcnUuWnUoq
 DqU7HKtBcQgwzORyGB6mnz8uPiW36kckKEH8oRT4qMKlf03+ABt47dp1It9KtXVBwyYv0Ugr8Zh
 BnBmaLugAVfDlWxghOY5R8aK+HT7uxMpQBG38eFIz51tTeQwCJD+e0U+FiY+t8XqZOzp0Fh0qNy
 dtT/fKWxnk8FZrbr77Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

When MST is active, the SST connector reports disconnected even though
the physical DP link is still connected. drm_bridge_connector_detect()
forwards this result to the bridge chain as an HPD notification.

On MSM DP, this notification invokes unplug handling and tears down the
active link and MST topology while the cable is still plugged in.

For DisplayPort connectors with an HPD source, stop notifying the bridge
chain from the detect path. Plug, unplug and IRQ_HPD notifications remain
handled through the existing HPD event path.

Preserve detect-based notifications for other connector types and for
DisplayPort connectors without an HPD source.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index ae76cc17f407..ec2a332cdfdc 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -315,7 +315,10 @@ static int drm_bridge_connector_detect_ctx(struct drm_connector *connector,
 				return ret;
 		}
 
-		drm_bridge_connector_hpd_notify(connector, status, DRM_CONNECTOR_NO_EXTRA_STATUS);
+		if (connector->connector_type != DRM_MODE_CONNECTOR_DisplayPort ||
+		    !bridge_connector->bridge_hpd)
+			drm_bridge_connector_hpd_notify(connector, status,
+							DRM_CONNECTOR_NO_EXTRA_STATUS);
 	} else {
 		switch (connector->connector_type) {
 		case DRM_MODE_CONNECTOR_DPI:

-- 
2.43.0

