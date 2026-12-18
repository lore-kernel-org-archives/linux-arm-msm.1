Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594988;
	b=NRnBaCQ8F4jBL1GdUg4+F13QECBv9mKWytUnAMcDklaj8693IElMjP36UOWTsgRFkZUP
	 nZR5IC5WT5E7GD5Yz/DdSFzCJ8CZoB3kCCm7Sc2x/QL//8PpP9iWIhnH8NqXidCOpDRhq
	 anS1179myCkPXpZcZHGuC07AqvwaHKyUzRZdgILh/I/3HU/ayExz4KM/ZelJtueKkbJe+
	 A3czGU+DFmQJCd1+qPKH1IrXStEeYPFKJbOiXvrMiI/42U74bFwOkStlSDX4R6WnYKTqs
	 RchWI5Biz5f2Co7frUq7MAz+nlAqxsQWfJ+WM1LjfS8jnQp4cjrZ5p+ibSuJ47JnGMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594988;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
	b=lcHXEDOlk+TO8UCdoUXjPSzLMmgCcoEnXFW5QOphp75RGrusYlQ/l1dQF+L/YXbDSfbI
	 9hgW/3YOYikQ9BKjfhPoAScNkJlSUspfOAcHbBWuhDYcPCG4D4+xKQzHO/p94Llt0bv5J
	 2d/CTAjvv4MkG6KABghz9YZ3e4qgAWdymrbsMwQnc72AgES7DhgOLiieMgkp5n6RISrMf
	 lcBWP+AH3Qah58i0Xe+sgbVRycFdOa1/SS6+GJGv2iR6iY34rPV1PnXahvE9JEJYL+lNo
	 kS7XMOtgymmp3wriGF9nwBiClcNilO8L1KvipQ6mNrm+8bXZTWghjB+c56UimKMYr8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBP7nZs0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My99ajcE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6337160A3820
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6337160A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBP7nZs0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=My99ajcE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2KR173421
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=; b=nBP7nZs0zkZ6vANR
	4FNmrVuYQ7Bq3Z9fHLJXPue8p4hGFavl42PcpN5jyZnqPW5tbvXUsiqsGIrUduMr
	eRwmmpwMksIWsJi4MVloMG2UDwyW7RkZnIAhbVLiyhnv8HgY0B/kk6fB/GZDdpYP
	0j+xaHd2ezKwkpa8yEZBkSFb+jYEHMWSA4vTNmzuSTISj3+5bJrj/x4y3r7Fw7XU
	79L5U3P3vYvqJkqh8TIXF19oVfa/sbfLhu/QrDnCcnVaXktTtU4XvUEJF1iahAvz
	PEcd4YIsBWfSsyT+cj1PG1zlfCcR2YUQl72iJfCbjpCSsV4a486CCWSTdVT3f0OJ
	BnJG7g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vmj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so386132785a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594987; x=1798199787; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
        b=My99ajcEhcJ712uIjf6WRMJR9ynePX+vsslRBJN75KRPJ+KTZyULLE6KhNEnr4bAIf
         bQmrLuPU4Lv5D/nh750/q6b/3mpYab+DnFP/1Jgi/u8plKQ4iNkKuhi+advjiO7ZK6kc
         YoDeiTkfZyC6hXzwg1irGYyMmdYLsmGX4VP3BOKRvCbtwjg7riYUMnnvR07NJl/W60Xt
         yR0Ex6CK1jh9wdKuAdd2kvU54o8oCt61rKvA9S5Vzghdy7/KFY3kByPTTG/nDxGgIvtb
         oAnhDOm39BBxj34FKS0+27O3sZc8wKK7hUyj3qRagBBo/ZxzaHIHPgBmiJysBeEwXj4W
         Qu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594987; x=1798199787;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=og9FIncxS1SHli3dOX1qo/mg9DK2QRPiV/JQqs6ZyYQ=;
        b=xYqaOpJl/ZTLrAlCdnN7bKbd3mZ72zRxW0ZSWBOR1aNfIlo4N3jtbQuS7tNvesKbaM
         O1iXFCzM9V/IPGZqQdlC1p7Fil6UFA4q//PUK1pCb2Yc8GaXKoVmASGHC07XAdxrn1Br
         F0ygStzml5EKHEqizNWxL4dnHX99UHvLtwGtgqaBe0hiYQr6fVO/o3xXKdAODxTuMjle
         vBPQm5xbTF+t2qTfwzyyNqcOrUFjnZtmqxT21NxYeaJbr+XkBe1imvgZ4N/V5/h9gmN9
         XUvHyXa05nQmVRqNkZAXYPoO4ElXs+cL6rP5TJjNUSPZ7Qao9YomiVhGf4qlIHvXbo5x
         jX2Q==
X-Forwarded-Encrypted: i=1; AL+hErF0sYuibiajITirgyQl3BjgkbGjyHeObFmIhxzrMe/MhlXmjf7PfjBz+cHlPUV83uac0mpI+Q0xiOiFL5HT@vger.kernel.org
X-Gm-Message-State: AB4q+uG/BcPx6v0e5RDfRdJuzdeyXqugqBNOqK58FEV5Q2OYDAgi1CPg
	nQOciQLfNnb6CMXP4omMIrRHY7/S7DAF4xqmh0klOiKmUjjxE5SfNoS7XiakFQYkto/0raBej+X
	L6+GvRAPjUSKY6M5nu+H3b/OGZnbzZ4Wx0jVxDu1Bw61duTeRGFeKOYzqWJz08z/hAGbY
X-Gm-Gg: AZFdTZeVOmoEnbHZll8LjavM3FVDknRz9B5HF3q81zxOwEwy0ypsb9EpT84oDlfX5nQ
	65+xqvHkm6wSB0lh4SyGH/giCVKTV8VjorcBF+zFFwO5yVjGh2qyaRXtCYNIANHCTlq1YRDqPYO
	mShlAwT0TAWONYDAIm29jnd3zblp9oJa4iQeDAeJbdZYY+w0GhNOHpy7idC13zI0DNOZ0v7q6kE
	2eU3N5DC4JreeHTXarGl3ciSkTaijYYLuNaZH+zTfLwPam0rIicjWyMtihXhm7VyhWzFuLY/ZiR
	QuRS3eN1ovpKWr08pAI9vHc/6b4/JFFvXiOPW8GJg0yiM4hG7QKePRXLm1gL8/xCX+Yus1I/Gmn
	jYodVefU+JsFwF9vm6j2gUv+t8tY5oL2Tm82tTew7N3fEBGt6pvs2BHgkRkbPxN2YaFzMe5yZiS
	epREoAM5RQ61pKcjKY5Jot+IGqhou/YCRXHffvqO8ANaecaPmhwnGhwN9c/7mDtFlJVpyaTemN
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr768310985a.51.1797594986614;
        Fri, 18 Dec 2026 03:56:26 -0800 (PST)
X-Received: by 2002:a05:620a:6f07:b0:949:6a4f:bd35 with SMTP id af79cd13be357-94f125ce995mr768307485a.51.1797594985960;
        Fri, 18 Dec 2026 03:56:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:24 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:42 +0200
Subject: [PATCH v2 19/26] media: iris: hold back a Gen2 resolution change
 until the old sequence ends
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
Message-Id: <20261218-iris-gen1-fixes-v2-19-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5708;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DRItVaQ7wAzzXMoKgqIevBiHfHw3750Sn3TTaIuVKuY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR87vCjb4SFNJO8iTk9651rTj33kF9tYhjeGB
 OZXFPnlgx+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOwAKCRCLPIo+Aiko
 1X/ZB/48yL6SOKKwrbCuPwmhN438v6c5Xa1nuc9RNp1ehQmQ3y5Myfpmkqwx7PBzZ7G3uXXWX38
 YOAo/+xYFdeE7PfSaqN4eiDZR+NqZwZaxr8z3gwuq4BHPC6hS2DUUUK4V2looBVDqSY7JxLjrlV
 92xWaMN0kAS5+XB/smRmZuPzOKrYOYFHByR90qbtNysb8Zw+v5iylieMg3LaKLu2wW2bZL8uDNy
 e9pUJljfdge3sCaINmJic4Rb0v1mHFtbeq7tYz6ZazYAXHFQfO7Oh1Au6LTw3nJkkcOC2+V5jpV
 kLU+LQ4w2HkMJdG8nFZGtMIMKryPkmG1xiSkkHEwhEuht4Rv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: QYtnyT7yDazcnKfB4JYwkT22UyGelZ0o
X-Proofpoint-GUID: QYtnyT7yDazcnKfB4JYwkT22UyGelZ0o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXyaxjvyK/Drs2
 S77ddGqj4BRG+grrI8lSn8aH/Bhu4bYwJLXg6S+RXfNV83Hj45HI30Uj08t50/teVS3nvgv/ZnB
 l40HTVtlISEQ2+AUTvGWn3Qw6Med+FuByD2EZMW5ahivd8IRW74X5PR16FfV+inXHTZhAAARjZH
 tWB5Lnop14IDznOvpKMG1HOy65iPv+LapRLsRIedIRFfJsRijUYsCay81ZAeRzrgLUf+GkeQ9cl
 MnCFwGf+Ac4xi4OcgNoxuJCmPlS/bT1btzRcCszdZN5RYeOnfCafjkJ0/blxVS2wrz5TrDyhaLj
 dQz59M5fBi45rRv7UlQV4N4kXO59eFcY3i5RcqrQN1dSWLf24IFsNkNDmEGXNzPaCwN/+vT55Pw
 /6ZCUJ238v7iDC/eY/NdY1DHGot2a5HgEfo3xzx4uYAeQXGnwmwDuFuYqBnTms5IXVB1/h8If5C
 GYjxc79Aisab5Fma7fQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5Ur8z16AT9QD
 +PjT0J3DXNWo0rhy9d4GpRheqKlE6EyI650mBv3X9atGpAekvcppx5eSvcbvzlGbbRepwK4yn6j
 prExUizKZftcn0EYJY7Qqrz2CDjs/VA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f6b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=gol0PnM8UlzWhcK_Ic8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

FFmpeg hangs on most VP9 resize vectors with Gen2 firmware. iris sends
the source change event as soon as the firmware reports the new
resolution, while the firmware is still returning the frames of the old
sequence. FFmpeg reacts to the event by stopping and restarting the
capture queue before the firmware has sent the buffer that ends the old
sequence. The restart then runs as an ordinary capture start, and the
resolution change is never completed on the firmware side: the decoder
stops producing frames and FFmpeg waits for them forever.

Send the source change event once the firmware ends the old sequence,
when either queue is stopped, or straight away if the instance isn't
streaming. Unless it stops a queue, the client then sees the event
together with the LAST buffer, which is the order the stateful decoder
interface describes.

A client can still stop the capture queue before the old sequence has
ended, for a seek for example. No LAST buffer will come after that, so
treat the stop as the end of the old sequence, for the next capture start
to complete the resolution change.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen2.h   |  2 ++
 .../platform/qcom/iris/iris_hfi_gen2_command.c     | 16 ++++++++++---
 .../platform/qcom/iris/iris_hfi_gen2_response.c    | 26 ++++++++++++++++++++--
 3 files changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
index 21ab58e0aa84..43e27f8d0fa5 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.h
@@ -23,6 +23,7 @@ struct iris_core;
  * @hfi_frame_info: structure of frame info
  * @src_subcr_params: subscription params to fw on input port
  * @dst_subcr_params: subscription params to fw on output port
+ * @src_change_pending: a resolution change waits for the firmware to end the old sequence
  */
 struct iris_inst_hfi_gen2 {
 	struct iris_inst		inst;
@@ -32,6 +33,7 @@ struct iris_inst_hfi_gen2 {
 	struct iris_hfi_frame_info	hfi_frame_info;
 	struct hfi_subscription_params	src_subcr_params;
 	struct hfi_subscription_params	dst_subcr_params;
+	bool				src_change_pending;
 };
 
 void iris_hfi_gen2_sys_ops_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 759aeea44cc0..b621815afac7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -7,6 +7,7 @@
 
 #include "iris_hfi_gen2.h"
 #include "iris_hfi_gen2_packet.h"
+#include "iris_vdec.h"
 
 #define UNSPECIFIED_COLOR_FORMAT 5
 #define NUM_SYS_INIT_PACKETS 8
@@ -1157,9 +1158,18 @@ static int iris_hfi_gen2_session_stop(struct iris_inst *inst, u32 plane)
 
 	ret = iris_wait_for_session_response(inst, false);
 
-	if (!ret && inst->state != IRIS_INST_ERROR &&
-	    (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING))
-		iris_free_retired_dpbs(inst);
+	if (!ret && inst->state != IRIS_INST_ERROR) {
+		if (V4L2_TYPE_IS_OUTPUT(plane) || inst->state == IRIS_INST_OUTPUT_STREAMING)
+			iris_free_retired_dpbs(inst);
+
+		if (V4L2_TYPE_IS_CAPTURE(plane) && inst->sub_state & IRIS_INST_SUB_DRC)
+			iris_inst_sub_state_change_drc_last(inst);
+
+		if (inst_hfi_gen2->src_change_pending)
+			iris_vdec_src_change(inst);
+	}
+
+	inst_hfi_gen2->src_change_pending = false;
 
 	return ret;
 }
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 45440cd288e3..ebc25a9af60c 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -120,6 +120,23 @@ static int iris_hfi_gen2_get_driver_buffer_flags(struct iris_inst *inst, u32 hfi
 	return driver_flags;
 }
 
+static int iris_hfi_gen2_drc_last(struct iris_inst *inst)
+{
+	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
+	int ret;
+
+	ret = iris_inst_sub_state_change_drc_last(inst);
+	if (ret)
+		return ret;
+
+	if (inst_hfi_gen2->src_change_pending) {
+		inst_hfi_gen2->src_change_pending = false;
+		iris_vdec_src_change(inst);
+	}
+
+	return 0;
+}
+
 static bool iris_hfi_gen2_validate_packet_payload(struct iris_hfi_packet *pkt)
 {
 	u32 payload_size = 0;
@@ -219,7 +236,7 @@ static int iris_hfi_gen2_handle_session_info(struct iris_inst *inst,
 		break;
 	case HFI_INFO_HFI_FLAG_PSC_LAST:
 		info = "drc last flag";
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		break;
 	default:
 		info = "unknown";
@@ -352,7 +369,7 @@ static int iris_hfi_gen2_handle_output_buffer(struct iris_inst *inst,
 	}
 
 	if (hfi_buffer->flags & HFI_BUF_FW_FLAG_PSC_LAST) {
-		ret = iris_inst_sub_state_change_drc_last(inst);
+		ret = iris_hfi_gen2_drc_last(inst);
 		if (ret)
 			return ret;
 	}
@@ -717,6 +734,11 @@ static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
 	    iris_hfi_gen2_capture_fits(inst, &old_ip, &old_op, &old_crop))
 		return iris_vdec_setup_pending_capture(inst);
 
+	if (inst->sub_state & IRIS_INST_SUB_DRC && inst->state == IRIS_INST_STREAMING) {
+		to_iris_inst_hfi_gen2(inst)->src_change_pending = true;
+		return 0;
+	}
+
 	iris_vdec_src_change(inst);
 
 	return 0;

-- 
2.47.3

