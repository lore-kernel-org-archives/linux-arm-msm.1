Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411618;
	b=YuJaY+16Rz+oy6JgNWSkbvuLe2+PJjDnBvRTTostIoLnohbiePmZiW1m9w2A6yAQxQdw
	 lJkCeQEbbUnpFJx3uq0z9jy0fliE2CUZQ098JYQGLWEx18y5QtUKHhqJl0IybwF3b6daE
	 PtX7dtHSsRrCPshQe+91/xQosyWIlcet+/e7YLsObq5kkwpih6PV39yN5VzePRL5adSJ9
	 FtSgTLwOrSquEQ5ScDH2Fz3j7xbUZ6pGWa8urpb777WnmkGtAmn5iwPuXd5ht3NK+M6Lj
	 1kU+z5Lpr8DagER9SbFPmVj6smAU37BF1RxYuHFAF0vrMPDyhX+Sv/ADECSREjgRISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411618;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
	b=MSH2wbp1ubUp5aZ+AkfnUqXzpZOriKxqH2qr9Rf+D+6DNNqjHM47gDPubkimPYuFvh+X
	 SEdxr4pfyBAufmRKaafTPHSRcKKUtW+GY76cYla4EDhwIOeiskWaH0akwSYhKXlh811Z2
	 CxJu9u7pZoLxZJQW2ekIK0kjGu43mXoe8AKf8xHhZeDjR7kKlABS69d4EV8D60/SE5DSP
	 m1So5C+g5Cs9IJoM/v8sMnFdojR31ehnDJi6S+o/l1lz9y9k8EqmfyBxQuNDlPC/jJMMp
	 wfu8qmzgcTet7xpHrrZE48uenMZWsjVNr9Rqm1cRaOnbRaszmDcjHJnvLbpkJnrBmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AnvDhBhJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwUZQ1h5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83562606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 19:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83562606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AnvDhBhJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kwUZQ1h5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6Zto1716901
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 19:13:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQ
	PX/GWIyU=; b=AnvDhBhJCzzgQL8HTja0/QQDjzRHkCd6A+klvmvTrzDNpFLHHsK
	vzOY6ZtEuKjjFwI1WiokI2YxyJlpqEVTRThF07XQgwrQugGHk05wf1q/9qalnmBI
	EOIpRBitL22nMqZ9x92ME7/tRhMo/Jh5fiFQ4SF2I1Y9K3wD5xND8vgsTJWQqCfu
	NP6QtcATd8zZjDY9XGskssYLfZJFejWHMk6rJLOxpE6Q4QpnEqEzsPNeaEE35RyQ
	8YJFZ8Z07ITP6csNYSBEyjnYjqXfdsW8XWpud3FfAfC9Nt0EN06By71Ok0hlYqOy
	esagoLKT9SqjjORc3+CaXJHasL2abfeURdg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ptndj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 19:13:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so1314392a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796411615; x=1797016415; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
        b=kwUZQ1h5iyh9AB0NAhBfNOaFb+aeokLVkPh1wJbQurYmq+DIphQIyVhM5nHTqU2BJq
         qCVwz2AqhKFzKZZfUIlo5j5o9nasRxPSCJMpxLhdLvoPca6XnJcS4xbnZQEHgr3usC8j
         OLuDuyb1bkFvhdSlgNvLe6gx9Kwm7qKck1Qav+3zLhyjPM406sWSqL/WVYctwGVxDJLP
         +NObAZcHem6RCAeCNdV4DpLDV9Fw78o5QCqHiD/c/P8oh0Dya/4isS+5AHA1aT2xtMoI
         lXDrxopXjHSqjyk+KhlsLsmHZHWOxQ9JAUvuC5o6DHi1Oeb4JC09hLjB+gEjmkbKKbfn
         VgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411615; x=1797016415;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j/5quhdNAIxas9DLfFa2J7l8KxIln/48YGQPX/GWIyU=;
        b=JvbEP6WYk9QstIHlNWjy0xIgzGO5I9tnPO+TZN5AY6iVGl8vYXP8gyCpPMyVEU5YqN
         5eCyxjdZW3XB2zIjdJwfc+UKtIY4+tM4q2+bA5CM8ycSztc1KYFrCMU6/p5fpEaIpBEz
         vL3Yh+Qe/WFje7MHRjJR9ckgrNVSijuVYcamtjuT2mFqq8l8jy/dBWRY0bPvFzAIoshL
         1izRHT8rn5kGrxMOkcjBGlsidiFYIN/dYXXJC7mT9pPkIjbsHR7VfKGzNimolJLGXMZz
         ZJo5RI+HyagXj/o7qMD5b0pmt2zVNttezpEYNGTbUF1gRGtoqhBuu+NKFOc5iZW+10ZU
         6YLQ==
X-Gm-Message-State: AB4q+uHRjihzQoboqc65PcQ/Fh7/KSVlX9hL6M5/+Ew1uB+bOfMMl4fg
	SlN6MJB0nEsUVsIqMYTom6iwlWP+LjxBMWztVXn4Vdc/dcKY4JsOFbaSG8ZROB4K0WG64gJO3iF
	dMIpLURYy4A1cg+2RMS7V/jvzth8OF88vkftHw4h5dtQdqqrKdv9zy4MotQ9KGIhKYYDb
X-Gm-Gg: AZFdTZezIf6zgADKZENOLmOey4Gd7qv6u5HtF+Qx66vpOQfXyuN6G5obixxmLNZrXj2
	hP4BLjem/hd5di2zZy6kdh9o4gjLvtlvTA4Hng12BYZ2a7tvXITYBz6eNGJlDArQiljvftUUxjM
	5lFbCnfypIlW5FCjKRObOVUs3MTM09DY4CTcYhqAeINB47YLguiCY2iEKjyb5wyHCU2aNuhUj8t
	lHCe8uY8pNRLYePHgWLZpNkZCciCCxuGDQlEfN1GCGsyVfhCgSdGgDjuTcpgKkpRIO/n1tsJ3TW
	/43b2V8xVWAOqRBQb6F/LblBpflDP7l0Bj/TlL+nTk4AHXEHI1d8Lmw7PVF7E9NGk2qZgaGcQBk
	8v0BSVizKOQdIerWzMLUhjEKdorY2Hg0/jjDNlvfLjZbvUWFeKfzNquOJ7Dx7bmSk8+s9yJrG0B
	90SQApbmSc/0yb4LV9jXzZHugo3QEZaqdlU9rkIuvROOoNASUt9/ftX+XQdvm2jg==
X-Received: by 2002:a17:90b:3a4d:b0:3b3:b36e:8c3d with SMTP id 98e67ed59e1d1-3b5e0670b0amr2323017a91.62.1796411615287;
        Fri, 04 Dec 2026 11:13:35 -0800 (PST)
X-Received: by 2002:a17:90b:3a4d:b0:3b3:b36e:8c3d with SMTP id 98e67ed59e1d1-3b5e0670b0amr2322999a91.62.1796411614824;
        Fri, 04 Dec 2026 11:13:34 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm10579195a91.16.2026.12.04.11.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:13:34 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH] MAINTAINERS: Tweak Adreno GPU file paths
Date: Fri,  4 Dec 2026 11:13:22 -0800
Message-ID: <20261204191323.96492-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX+dwL+Sc9SCzH
 qw3qOaaLE40ZlVm6B3TSBzEAnHP1bJ74r5j2jR2cMtqz1dF4LH9+Uz7NUHVfvDEPjGqDFCfNetw
 4UEVg+TdkA39+W3bj70g6HaQbIwWnb8FgwuBRMBNKxROrFCGMrpcqXr131w3j/K0DGdh31zVb/M
 IUo0vIUNuD5PtJymTG9EJTcSjGU2fus6IYYoI+c3oP5cHe+zRNhzRNg7AswExq8WN4lje/z2v/6
 rS0Qe0Fz4ZaPZamopOGJZsS0OvkrXvnBFofuxvdMChS0ldZRgRk4dk74j2tRtJVNq0u5NpV6OKT
 O6mv8P6B+iiYPHDv7a6b1vm9Y/rJno4YLQrHUt/l0lrUBcwtYX6pKHECsJh619yke77z17cuZMJ
 FCzW4ZTAyeZv8TeP+Sx2+RdI3wpPIbLDzmxblFIWF28uZx2XwlMwbfOc2tcTb5bTCaJRRPBJ7DZ
 a4P/v+2VocSCA9MiEbw==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b1310e0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=vp4DtHCb_Zr8ewMeamQA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NiBTYWx0ZWRfX7Pzx5xHYGYx5
 wv3nzZmZwROYeju/eqKN0GqrSFoOGUbTFl4mrTyl+Z33utWin2EKg+GfJ2wjkEDChaobOu7UOef
 hGqvyfsvhdHhBz/QBmbJEFNTcNnUbrM=
X-Proofpoint-ORIG-GUID: Bjf7y_BN9gdo59nReNqFc6QZX9IXcIBN
X-Proofpoint-GUID: Bjf7y_BN9gdo59nReNqFc6QZX9IXcIBN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040076

In particular, include msm_gem*, msm_fence*, and a couple others that
are GPU related.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 MAINTAINERS | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3091a3e37f47..ef2bdda8f44e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8289,9 +8289,14 @@ F:	Documentation/devicetree/bindings/display/msm/gpu.yaml
 F:	Documentation/devicetree/bindings/display/msm/qcom,adreno-rgmu.yaml
 F:	Documentation/devicetree/bindings/opp/opp-v2-qcom-adreno.yaml
 F:	drivers/gpu/drm/msm/adreno/
-F:	drivers/gpu/drm/msm/msm_gpu.*
-F:	drivers/gpu/drm/msm/msm_gpu_devfreq.*
+F:	drivers/gpu/drm/msm/msm_fence.*
+F:	drivers/gpu/drm/msm/msm_gem*
+F:	drivers/gpu/drm/msm/msm_gpu*
+F:	drivers/gpu/drm/msm/msm_perfcntr.*
 F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_ringbuffer.*
+F:	drivers/gpu/drm/msm/msm_submitqueue.*
+F:	drivers/gpu/drm/msm/msm_syncobj.*
 F:	drivers/gpu/drm/msm/registers/adreno/
 F:	include/uapi/drm/msm_drm.h
 
-- 
2.56.1

