Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397823;
	b=mH+embHIP1M9uChdJSU3l2QK+HrmlwF3IfVQC13fVc62ZO+4Y6j1Tj1sQ7Gz/Kcm9/Ad
	 hgYwRUcwFF/aaAbfGr7mY0gcSKVO6ksvG392HE1Sc9q4euzly57caREAfF4LIsbv59UPj
	 LH+Tuq20iQ6xxdh/ue4TIVSYsCAfYeLS58f3CfLWtSndQkV2U6W9/OTRDGQrbh6HuslDt
	 jTfXjXpVLtZGT5ZbjhOfQeDo3SuHp+fiK1YCi2ZyOEJyMdpIgM2YOVBX0FVoJIYuuM2+W
	 E4OgqwUBygCCHEtXlaTc7oVKaX/VvitLo705+I0roDn7coRCWoZcWaxkIyEBgSh4Y/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
	b=gDP5eo5P3ynfPoQAL4XWzCxQAVC4NZpWYJrXhg8AKPb8qvW4RFYu3BhDDHCr73CRDwWN
	 L4+KvO/X2YKvh8u9qXifrQXKWU2XddOdP29co53sevvfO2FsfMtw8zsd8J/Nc3EZV5yJ8
	 Sj5g8DjKymmykxcK8El35oKsbqSotRQ6OsY5LV8th+YHgsOwVGNbLlGHL/wq+9fAsvmvY
	 3vEWx2VjuDqJpfsW7IV73Xgzh0yIuwXXgf9QjVdz5COtKa0QXcefK2ACA8CRV030qobZz
	 y0UBZPL1KV1bo3vKPKM6eVMUNuSCyi6Ol8hLWhCI2kGwV2Na1vamfzAm9tcNLpvpeVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOKkaJ7z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xgw1dSJf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFEB606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YOKkaJ7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xgw1dSJf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmlfo1200440
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:57:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6NO+sWnNGdAs+I+7SD9juC
	ryuzi10rEYtycANe4Q8GI=; b=YOKkaJ7z1nJ21L/oZmqWIG0WjEW8/zPd+JqTzR
	emFAzo92w77Cv+/vxyBYmTjtDb+KmXwKNsnHNRmG7N53wDGc24o3ChhrzSTNNcJj
	5S2iwyZY2xy1xAJ2eUG4DAj18duujyln5KAFACSHcy01xfFqNJcXi+JvAzpqOcI9
	fB5EStxhI/O99B/GuhTBfHZa/liAe4hEP5M6hNNzqvhQaby6UiyHE7Pns1oQcJgz
	ybii8ynzuiegUGl+SQeOIsXZPBOsSiU91y0ThmM+AE+rbaEUPerv07YWAwkEwATp
	kfNepQwjy4gS8QPEcESeCAI5Rtlwmx6BKJp6BY3ZWjOfti5w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh3203-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:57:01 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9523d235933so610069085a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 10:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397821; x=1799002621; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
        b=Xgw1dSJf6DXaU3R9kTTzxS8hnCkf4N4R+Toy3kU6IChGaah5wGNIKZt+mS3trX7IcO
         kcBpKWp1zNi3hxuYzrHd5Qa0jqRNoLqPQeN1HwLwKzFqyJWzoij1z1rAVY/ndXByQnmh
         hz7IwpNNlf3lV5eNOg1pIkjsDK1sX5R+hw9sniVQ3uIJ593QDBF4IBjiArVIW9iElwng
         vSEw1u/fyLVc354R03LedX5vshbKek2h9J+BP6EQoZbumdYONob7/IyD0ca7+s0zuEnX
         g+M80HxMFyK3W4vZj3iti7F2RioZPXqviV7+wo3QRJ2p6p/QvHjAwZMm0bzkrD+Zyy4f
         HnoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397821; x=1799002621;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6NO+sWnNGdAs+I+7SD9juCryuzi10rEYtycANe4Q8GI=;
        b=Jtfdl5Vbu3GZL04g8ts9sLHihn93gGtaHZIGTyLKBgkExjU9X4qlw1saOEWW57VUzM
         CSRfyuC+9YdL15TnizQBcTXX/ew+4G8VDDTLUC0Cd6ZZkUvVacP6TpK6SuHwLPTw93yA
         ai2iytECfZQ2t5LtbybYhSYNNG51yLVopx1j/96JyxbFMaLJ/8xrrTBi3/DRM/U94jw9
         odW4K2XOxYqOzPx6Pd7RXPoa25RS4pC9+bd+FvGSHJmTOChrxYuGtvNno8SfV18+HCAe
         34F18kI2E81Moq3HUIbMZcGVS1viADrM6XCT4/Fk12a1RFqMTNzQaxpB29+qckhpL8ZZ
         J28Q==
X-Forwarded-Encrypted: i=1; AL+hErGmDKTSHw1EMdZZGcei45vcbYaMza2cwqePchMB7sq+KLUlaLJfFUnaaxHcJt0c3dFAJ4yEimq0hFqnoHkE@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Q4/IRRoRZBKdhzAj3rcWNs3o5sbCA/sJ5C8RVxKPVn88v0q7
	3atfQmaackEksDck7KZOL6JNpCCXP+91XJbrkTAQWD/oEv4/l16Lq1LqFx7KSitlhqke7/yLRtI
	SqS79xoESiUAdpAObgF2lDLLALmIsao5/3bkW0dWVr9kNSb+e2m6P+O+86LQDILRIXEtv
X-Gm-Gg: AZFdTZc8VSnd7VQVegliGIjJjaMyMpQRjYHibN5kcdLDQe022q5GQusPNbodS8BFbBo
	g5nNBbE3T8LAb5F40poTAPJ7Eke6325+nc1YS/Et1SQHm7LkteD0uh9th4vb/lwi/aauUxfaAGI
	9ARDTmpZ/+z2m2Cz1C9PFOn/nLeu5bzKCgyr5tuhSoGMLpwcqq6mN0AmUEL4R9d4SnSyKklq5mR
	iPvNYXMHmhQh72BYD5ql7SKjK4PjHhHLXj0ghMtcGjS/DQAcLFGub/oahbJYEXTQzYcV73WkCA2
	peUyLGU5c6OKTMndijuKIK0vxhDMpfN//+VlITGy7eMbl/oZ1B70mk6qEx8ljTnJgqGjtTEjDSF
	YVk06HFlxI9FZtleYEjXf7+jqW/xparlXmTw6Fxm1h4Ch49oCv6A9gFYhlo6TLGKm1dqbAWFMCi
	RQesqpJVq2nM/w1QwjVXM8V4MxFtvvcFB0a0i5XmnQJcJLG9lJSwXt+lrvLIiRqY6gBo4R2nhz
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3213803885a.4.1798397820636;
        Sun, 27 Dec 2026 10:57:00 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3213800985a.4.1798397820116;
        Sun, 27 Dec 2026 10:57:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c775898a2asm17282711fa.28.2026.12.27.10.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:56:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:56:56 +0200
Subject: [PATCH] wifi: ath11k: add sm8450-hdk to usecase firmware table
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
Message-Id: <20261227-ath11k-sm8450-hdk-v1-1-51011983ec6d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHdfMWsC/yXMQQqDMBBA0avIrDuQBKvBq0gXiY5mFLVkVATx7
 o11+Rb/nyAUmQSq7IRIOwsvc4J+ZdAEN/eE3CaDUabQxpTo1qD1iDLZ/K0wtCOS7by3lCvrFKT
 uG6nj4/+sP49l8wM16z2C6/oBFGJrKHUAAAA=
X-Change-ID: 20261227-ath11k-sm8450-hdk-e8fbb8e408a0
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1197;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uZuFWZAOOn0WcOJz4JvG1D0jmngRR6UD75L6reqIaow=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV96UbvPvZLMcUfBviEW3KI5+RCQ/pBSnbgil
 T11MdbsDxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFfegAKCRCLPIo+Aiko
 1QE3B/0eqPKxgehA4Rx/0LC5mgaCVwbdN7CKfuR/qHb/WFDQMQRaBpSs3+czraxxA4ebAknf3K+
 mVRw5atB/Oqdjk8a8llw1grSurfTy4Uuf6/pe1bDbDi+TNcQqbp0LnEc2F+jT0d1F2C+GtPR+HO
 RW5k/spxuM6B40OmBjipjkRF42kOgs4WvyXyZe79F1Cr/yI/YiZvNqW94o6puoS5a08zN8ah8k5
 sLnsLl8mk6bCmjez1IbGRwMUMvEoMcE4oLrAv0xcCug1BphJenh5YmGPG6UhxOAkU/S4zy8i3a1
 f+bsZzZMIi2KscGIbAjSt3dpgxDvztRwNLlypmIbLH6Qd1wp
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfXy0ZcCkpx671F
 kHEoHsQ0ab4u8bHj5hYQ2gMG/ylQGgY3L/DmZ+FNavCfgH8YjeuIjV4OfyHGHCLDKp5mBKu3knY
 Jcc/A3YOP3i+vBdmTdGtArA6Xsk7sFKk6itMRIxHkOJTSBUUIO4jm03E3PQRmxwHySKkjDZBRIY
 eA9LdemTotS9Yg1FmkSi/ic3Oo+awIw1Jp5mmnf1cv8kbVhFyzSx5joKLU7zf03QS316AWwMnDQ
 otlbcO7GxN53/XzdBIgtn6vrsHJzZAB07+eAIkkkIx5yHBYRiUa7wnFLS9b/yenr4D03VeKH7wF
 cj/19r0ARCb4THrUbX7QtHbK5SKbEpiSnI3Th2pwMZatZfzvUveSH55Ibm7eyl2L+FhAmHuabHQ
 ecjtKOLYVFuovAW4D4YfxZU/f1QY3G9IQG/LtQ9KyyJpOEvfMpM0WLfgg5tldB9IG7TW24Vci5j
 M/AAIt8jkQPzOgQRUAg==
X-Proofpoint-ORIG-GUID: B49kb1d5_vr5kSDxNn9SwjCzqLeBWe_e
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b315f7d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=OmfDWemAdIdMLaf02YUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX6QeYsbfDo7TM
 xOZ0g8mGQIpCV64ZnvM+ckB08+od+vrhHuusId+OP3cWtn/r2ztrymMhDTp4xy2liFKfebal7RP
 DAP3Cz0KmGG7LImegFgHrzfdONZd++c=
X-Proofpoint-GUID: B49kb1d5_vr5kSDxNn9SwjCzqLeBWe_e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

The board files provided by the vendor for the WCN6855 on the SM8450 HDK
are not compatible with the standard WCN6855 hw2.1 firmware. The nfa765
firmware loads these board files, so use it on this platform.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index b58dce133244..c2821f50041e 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -1055,6 +1055,7 @@ static const struct __ath11k_core_usecase_firmware_table {
 	{ ATH11K_HW_WCN6855_HW21, "qcom,monaco-evk", "nfa765"},
 	{ ATH11K_HW_WCN6855_HW21, "qcom,purwa-iot-evk", "nfa765"},
 	{ ATH11K_HW_WCN6855_HW21, "qcom,qcs6490-rb3gen2", "nfa765"},
+	{ ATH11K_HW_WCN6855_HW21, "qcom,sm8450-hdk", "nfa765"},
 	{ /* Sentinel */ }
 };
 

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-ath11k-sm8450-hdk-e8fbb8e408a0

Best regards,
--  
With best wishes
Dmitry

