Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598199;
	b=4Ba1IoQkj6M4aX2ML8Ep0wgUKJcczcWqXr9KDMYgnZkT8IxRX2Cu2z9DxFaVYxew2kuD
	 yF29PHNmVEUAFvQaqRmbX9MYB5Bl650IBpiTwrb+ROI1d48SQhH6VBwt/Fc388mAKjhyC
	 UmyhBOm0SCXPI1AnAHIX2lAXR5rpnG+tmhRqOGo4mLl+lqusxn3ODN2QhJh3fsYEMjTsv
	 7VZ0rb5IgRp9EMCqCTeXPJutGMVrByDVUOBG8ikLpuO7AS8af9ziZanUbgl377rfX4KGN
	 NjYbw/qnBWL9p0xEKGn0EXsNzvthenAZUskqxVkon1r5gn+Mim1WySAJLhUPHdISyLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZcXRkSOXm9d4mrdW1Zv0aDc9tvRLoclNuU2TBcX/Gy0=;
	b=R65TuwSXerf1BsTl2zfP6aEDBJCxt0uVRHwRywSbhlrvUB4gJq8KJufsxH1YZtHMS1Nm
	 cxHqVzVV0r3GLmpJblP6KKbh87nH0tNvsn+7EfHveAjNgklbb2l5pGv53zQhun0yKY0Dd
	 8JwsbvAgu85tg2nRnBggDqw77FPTp1fUEIm+DjIU26b706VN8YAEN+T0yvsqmTyKauLmt
	 njYV/GonoW024waQ3od6osD5flBN5d90pnXdEidLJmMTAX15Q6/KFuOaotG1A0NVzMMSb
	 fcWU62U+7tzlbr8DAb9hBV7oPJVgbe7Z/mdSPJqiKHeB+3+GA41WDDkfziex7iHO/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjIKZT5S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GYR7+be/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCD3606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCD3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjIKZT5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYR7+be/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgAUE1084964
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZcXRkSOXm9d4mrdW1Zv0aDc9tvRLoclNuU2TBcX/Gy0=; b=bjIKZT5SYERaUYNs
	VI0mgt44FYDUWCV0RaE+CxYTIKUlAjmVH28jHLLMjoz/NWKiC0s1+9pK/Iw8RmGW
	1E8MORz+eTw6jU20jGEY1pF1HNUP+Vi6Qg55WicmYVthUnAl+F2eSg8BL5CWEV3E
	8zg3QMp2z9KG5azzVGdXHfMOQXjZ/MVru5QdlDao6xqrgQ07ZJmT2EgeKKtj4Oz1
	Wfsi3Jy30Wg41xmZUn4WKu4VfMZQojk8G5zOz8erQp1m2h1gOnx5f7JihkY7pw3y
	IvvrVhuwBLJaxt3t7H8XIXEI8ZaiMV4fSqg9iWOamP52Y9IONLzICcAnkCUi4wVt
	Xb0hmg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbrmq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:57 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92109408212so32304916d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598197; x=1798202997; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZcXRkSOXm9d4mrdW1Zv0aDc9tvRLoclNuU2TBcX/Gy0=;
        b=GYR7+be/dDhmHESyUNRNFMJtj3KWfvrMNgt+gQd6tYR5N81SUMpQiDpw2wWVV34mh/
         55QHO9f2GwgP71m8sPDA3mnGJzhwt7iPgmBvafdZOaSBSt6U86kr+U5eH7dUavcue4N5
         cDkQEZwZ2OXEdXuw9c5B4tF44qkZ9h1/XAPS2VM9e4GAwe4Yq+zHxwx1t/i6GoaWsCRN
         IRb6oE4ce1PEol0LaQMdgn7yeZrn1oIZIGGL6bT85PbG5z3y6b2t66n0pGDYUJ0MuTug
         t7TUs8waS0Ep6fVKuDlCzKYSPhHTUk/Nk/9Ap/AU2CWndGf5qtR6w2g1gY/hUF446+oY
         B5Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598197; x=1798202997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcXRkSOXm9d4mrdW1Zv0aDc9tvRLoclNuU2TBcX/Gy0=;
        b=ZDhRwH4hRNLfF7Jxo2H43LWdzpqYYcmOu4n3ymQVJUSq4U8X00AAxu0asuIwYAdxd5
         pLBIFfny8UlwfO5RL/r5onp0tRtrXtrNazskyPUBc5SP93ni7wJjsEUfLD/0YdnxIP8p
         DtYBrF2rcJxwQqrzNx6GNAbvQIiovJmDa4upevGLc+wdJOvsGvG0EFAOBALT9VJkYToB
         k7txGj+TqmbvqMZmVyR0t+/blLvULEgTnnyjtts9W/vZC4QLndVC0C7gT8U6Nern5fLU
         UPbqb0wwF86xguNRurJXXbdZ2zjHbRxwtNP0303C4gocwmNl/ORf+xarrv9yUPHX1pr4
         MV/Q==
X-Forwarded-Encrypted: i=1; AL+hErFVocStHaPXSwNquDeVVegQ8eLPOZjVyrBlShsV73srTMcPReMtAdXK9sB/laxCGIzC5ySGmrfy7QD+3mTc@vger.kernel.org
X-Gm-Message-State: AB4q+uGzOW9nwNlH/ZDOu1lL/tQvXQSPC49mp/Le+b7vZY5ST+KmnV3P
	HXJ24BPBYad8HVvp4eMnp9MsAMgWW/5uc82YwF40bioTflqQfXrXKG/kvvx9SixpqKwvuwecVJ/
	bWee2XywgQQT6cMnElmOnrBRLxS2Zx/ueqn1r0hsnR2EyKfzm3IwNF+azq1hihQ5MxC/8
X-Gm-Gg: AZFdTZccRxMT/SB1D0cHGvVXmzCcaGEZeYj4fGhres1AD5A54aiBgQOHcuD3MQlour8
	b7FDGXIT9RoIB91q1VIRSe1K26/sGQmKT92kMPnHKKGeNoDmG/W9TA8gClDQ0ohixhkvrAwe4XX
	/ey86kaCHl19xw5kAgju/lm+NTMuWzuUr0gOhtoIop6wA60WxhLdjB6PijBU5snRhisfDmGwqFF
	euONfkvkCjJxp1fQqJVqwRUwq4XvhD9SXQg9/umy+UGjRuINEcIKcBoHMYhtIz74JxtbNUozFXM
	AFbxZ8dDvPJaE2QCvXnifbQKIVwA5B1WOrbgRx4dq02ehzKO6OZHEQu+fafyjwfkxhdaY2MdV8x
	ayw8avuGnhbb0fn4pLHWd6T/SEvI8W3fc3SviZcdxwVVhEHLExVIvqQnV89I88F9/bAJnCYAEDZ
	kaIsTOCtR1SUuI9nhE4uUkaN+Q4vaQu0cN2inWsYSE5P76JmpzgLcBjaOoM6mTap6Tb3Lw7Q5m
X-Received: by 2002:a05:620a:400d:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9504d8f859dmr401781685a.26.1797598196578;
        Fri, 18 Dec 2026 04:49:56 -0800 (PST)
X-Received: by 2002:a05:620a:400d:b0:94a:cf7e:3d0 with SMTP id af79cd13be357-9504d8f859dmr401776585a.26.1797598195927;
        Fri, 18 Dec 2026 04:49:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm2410605e87.26.2026.12.18.04.49.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:49:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:49:43 +0200
Subject: [PATCH 2/2] media: venus: vdec: implement VIDIOC_G_PARM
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
Message-Id: <20261218-venus-g-parm-v1-2-17d9e7dda228@oss.qualcomm.com>
References: <20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com>
In-Reply-To: <20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2164;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=JVFXsRJxUMjyLpnfuz2O5zLGf9/KgxrOmvwuuEbnamg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJSvskAV1uOS+l5dJT5I2Ce/Vq/R/pgyfFb3+T
 VewD/Rb0B+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUr7AAKCRCLPIo+Aiko
 1YzcB/9bXMjIKC/+QxuV5gWNKeFgvJ6TwP6/UV+jyiYSQue4xPkwMku9CzALAFb0dHJfXXg01HM
 RKOgX8ooZZcoEYxJfJJyh7nZuvwLmTt10azahVHEJ1v1m32OXkkhjq5r6rOXJv3Wi9BcY4+40jO
 /jrPiwk/p8mzIkPq6NWtukxdyFEOumfze7NU803yXQbLX+vpiNkWBzwNqo/qf9H3r4TXtNy49cK
 l7pNLsQeoQ3CTk0T2xO48X9YVTe0gcxpNtT+R2eRskvoPws8FBFlAiWUsmq91ySfSICVVHrxcYn
 7pssubsXqgkivt5/66RLRGrqbmeelscrRVjSeZe2RNgnKWQw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8mcIj78Oz+kJ
 NVKd8nhjaq9N3hWVQ+PjC2U/m6NE5FPn1l/HV1YLIRAT0C0E6QbaHHJFHDPnW8fhUStukRf91rk
 EcGDCq9YKfaxi79t0BsxiN5gy5qy/O6FIGy++EKvi36U24BWeNqyXOpBqrkz6h3bpshyRYO5oxN
 vvb4o9FHLQo1DRAyAYh0fyPfjYwQslmFD1hs798NAZSiESFLCg4LGHpDkRts2vEOR9fugV8dlNi
 drBRRrdg/ge5r4YmBrWfEK+0n3sBrNycK7mewIWohbAe9htDrVUsFy484Y+29WMkHGpz42gZz4w
 26SFo9999mSLMa021w4r7iw1hk9YVvO0W/Q1CScupmNyYPrgrfgxQv51kARsM1fDDOIKOBboCky
 Ua5+HS5hXSv2ijjLLruM8pLr/KX1kq7Avlja+9m9+k9tnfgMqx12aJMyEshevMy4BnvXlM22rHe
 6G8nRuUieU2akJ7TAWg==
X-Proofpoint-ORIG-GUID: F7Qn0t14DcHG8pe83IRLfuvBlKEH98eB
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b252bf5 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=8OXtxgLs90wvgXRAe9IA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX9UhF4C+cCJX6
 eQbH14WNEyp9NiPCfGRpmCyIG7AG1izhbjIiUBnCCGPvLY6kiFE/PPaEV5ZBLwEzTfllvfQpS6a
 FSEdT65Y7jFU9rvexbmqOPVXzSA7zMQ=
X-Proofpoint-GUID: F7Qn0t14DcHG8pe83IRLfuvBlKEH98eB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

The decoder sizes its clock and bus bandwidth for 30 fps whatever the
frame rate of the stream: GStreamer only passes the frame rate it knows
from the caps through VIDIOC_S_PARM after VIDIOC_G_PARM reports
V4L2_CAP_TIMEPERFRAME, and the decoder implements S_PARM without G_PARM,
so the frame rate is silently dropped. A 1080p60 stream gets the
1080p30 clock.

Implement G_PARM, returning the current frame interval for both queues,
so that applications can see that the decoder takes a frame rate.

Fixes: 7472c1c69138 ("[media] media: venus: vdec: add video decoder files")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/vdec.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 4b8bd5cda2db..8d4cbb6a86f6 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -496,6 +496,23 @@ static int vdec_s_parm(struct file *file, void *fh, struct v4l2_streamparm *a)
 	return 0;
 }
 
+static int vdec_g_parm(struct file *file, void *fh, struct v4l2_streamparm *a)
+{
+	struct venus_inst *inst = to_inst(file);
+
+	if (a->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
+		a->parm.output.capability = V4L2_CAP_TIMEPERFRAME;
+		a->parm.output.timeperframe = inst->timeperframe;
+	} else if (a->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) {
+		a->parm.capture.capability = V4L2_CAP_TIMEPERFRAME;
+		a->parm.capture.timeperframe = inst->timeperframe;
+	} else {
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static int vdec_enum_framesizes(struct file *file, void *fh,
 				struct v4l2_frmsizeenum *fsize)
 {
@@ -642,6 +659,7 @@ static const struct v4l2_ioctl_ops vdec_ioctl_ops = {
 	.vidioc_streamon = v4l2_m2m_ioctl_streamon,
 	.vidioc_streamoff = v4l2_m2m_ioctl_streamoff,
 	.vidioc_s_parm = vdec_s_parm,
+	.vidioc_g_parm = vdec_g_parm,
 	.vidioc_enum_framesizes = vdec_enum_framesizes,
 	.vidioc_subscribe_event = vdec_subscribe_event,
 	.vidioc_unsubscribe_event = v4l2_event_unsubscribe,

-- 
2.47.3

