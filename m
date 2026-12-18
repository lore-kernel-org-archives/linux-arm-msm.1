Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594983;
	b=UhyXMKJV5+4Nxlm8D7xaC9Z7NxT7esgxrZtA/wLLHDZT2dc1vOOIJgYQZoLA0QRdtSZT
	 DfYCIrHZw14nNg6BxbiNLdG22507wUjoz0x9RzyFJOKWaOdn1OA6bMkibORtMonD+pPHZ
	 ewsP5HDhNoCPBUmcW3EB4CXPlk8+vYrJLlfFsX/0Jiouh4VSYZzh9OCQzSqXsRXVDHhp6
	 3qkbGfev4XkOKtM5BIwN1Z7eaaLnvuddg7Ap4W7um0PCt3XWs8KC28WQ/rSdvGsIvOBG0
	 DnHdWQRv53TbAvXy0ExdGTdB2/43zNWjzV0y58FEDojYKiS/g5hLjDoG8FOubXzvnjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=;
	b=TjypWo4L0SszzoRTc1UdqCfeiREMu5aZBuUCMnnPaTER8C1GaC5jPNpV7vqxfz2yghRL
	 G5FazMRDyFKmBDUvl5SfXglJsnNpEbmddXgXzDJA9v30R/DWvnu/UtTLH+64RM1Fv4eAJ
	 lD0RAV3w6GqDWHhvh+vwVvtdo68v0pnmHjF3Zydtg1wsvtNHQ9OHi6dgNlltiQ4c1NmTD
	 lmgx3ovAUp9V/Yd9t68JP7lPeHASbNEt0AvNsk4vU2b9rf4TksA0lrV6HR4Yov3+orJ3E
	 3oQC8txJ/4Tmngpq5yO/MKRUjVOGsa7I4Nxvk0KcN2IBnfbzhJ8y0C1fFz1fayu7CyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGn9htge;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIR1PaVR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60BB60A262F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60BB60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lGn9htge;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UIR1PaVR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftEp3727653
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=; b=lGn9htgeiICs8pHg
	QcjWkyqul5IZDn0mwqkUpLUVYSTZgp+FbfBwRvcjqBu+hJHFtCsEiV9qKjNbg5YG
	3jQrJ9tBEK0bIkV3DmNylaKopxV967V4xy9O0FPs4EVG1lT2VVYTC3r7gBQzYZrM
	Fqc8Bdz3M3jcqzLn5EMq068CAI+qhdaIq4u9P8MDy2Vp+Nb4Q5ei8DDJb2CnFv3i
	ZLiQfrWKAFyK8v+26AfUvFh2QfY8LVvKOTrOgup1KvcBClQEsH2rEikE7e0HuGe8
	JkYcNN+3fEXa1JPOYprAbomOhOjfkzhFmCiLHssrBFUkvVDYVQqi6S2QjyiJGRSV
	kasw7Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so342433185a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594981; x=1798199781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=;
        b=UIR1PaVRkrDicoc27Y/inu+3sKXA0Lr64WlVGe5OFyO5z6225fix/BN5M/a5YP+M90
         +WZ7w89ky1VE/A8tVQ2fwT1fG2ZHFR9TcdRqYN6k5Y4RzagFeJSYWeFy5Tt40Of57BIm
         B8wObZ+21BMWyGybZUYlEQbqWJjKm8Hh3kpbU8ippM3wqX0JZRB8ZRNRdwh1gF5x8iYf
         SKQ4DDD+cDDJbRqpUB6glrasAmjLeQwn0re+1n6SSYECeLovdAE1lIKmFuTnxffBaLc6
         v6sNVUZ+XrVZO0zda7AUInIUWlG2Lw9ylud3dK0hScyN4Sm9TR8pnTgH35DqXfGG2hXT
         G1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594981; x=1798199781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqZssTltsogW6N5VuJ4u/ow+Se85ukvidoJgnocWDvc=;
        b=sHgdllkUzY0bDKTfebwVgCexeZ/FWQ4rzrVJLfDvXHNnmPlPzmrA+TfrsMbpE4BiDP
         dR+y/rkK42D3dY3wbxEmUp6/asw2twxKyQ0ABmzNYFt1Shn/7+a9DnIKhMYXSpoKp2zJ
         LUFGZwdJSSZuH/V9yv02PX6dQ9HMQD0fYsW5m+4qkNShQ7S1MuajvpClwzH9ajL1KkP9
         A2hUuICb47D7EzgpqvebyoSqZHbuFXqZwP6l+BL4ZMMuEOaG4Xe3ReO0JUivXFmPP9SQ
         5d5buiGq8SB+52M5CuF1j1pXYxbPn1IlJkS7Fow+uJzINBaZF97DnyQVKukVE/YOKTs6
         84CQ==
X-Forwarded-Encrypted: i=1; AL+hErFwdi5iodLenB25IENmZwLDFLEISgnnSvH8R+OeB5AZtcAmOa9PAlA5ywGUWcOYHumyry/Z1q9vbeOXqGZG@vger.kernel.org
X-Gm-Message-State: AB4q+uGUUGbq33xZmRFXVkRt7NN/Kj5QTsAvdmChCn/xvc7cSVrsFQiI
	gQs/xNJDB/92FyIkTWBWoB3joNcF1Z5yYmEXLtRAL0cm6WMR4hJAESiCvXA8VrXUJ5YbAGI8a8c
	E3UgUCt0jAwFgeU8TV9OzjAqVxAkXy5XMFdUg0tabGdTdCSm3f3o0cieFi5YKFmnLi+NjzW/Lkd
	Wz
X-Gm-Gg: AZFdTZcpEaTNZRcthI2pm2l/Xg9zLFmDYFv943y5AC7iuRVr3hfMDcAPU53G2WQ0+b3
	vdNIO877KTM8m0UzceadXEZMRK08ID8FcL9r3isGBFCmZgjJxFydmIAHiNk53N/j9z7e4LxLUdq
	VEfYzI15sEoxA3Otqac6U+5s9u+xi5F20UWCGq8aKFTeVFJylclcKrLDPa6sdCjqH8Gy4z+lwi5
	vzmEkh7XxjdDv2ttw9xBgqgCafqaSsZsBeei5V63sJHkYd0O89jltUJGukbghqlp1TxcYbxcDCd
	41qyLkwNa0If3+s3zeptkJRUqFF1gZ51K5LCPIHQUsmu4llFmja3+bDE7MSXVklv8mDJ8UKeRgA
	vsuACoKSuCM5b3vjofrmpS+iFfCVF7P/xqWGGO4pD0UnUc6EiM4+eoAK/61OH92ai6DWo0f/AXB
	uab6JkNzotCoYIX+OxFf/Gkm0EG30xrnWNMAe74kGsSFiPDgQ628zlKonGIuaXVopD8Izp9sws
X-Received: by 2002:a05:620a:4407:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94f12b9f7b5mr874976785a.73.1797594980920;
        Fri, 18 Dec 2026 03:56:20 -0800 (PST)
X-Received: by 2002:a05:620a:4407:b0:94c:b03f:1e82 with SMTP id af79cd13be357-94f12b9f7b5mr874973285a.73.1797594980447;
        Fri, 18 Dec 2026 03:56:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:18 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:39 +0200
Subject: [PATCH v2 16/26] media: iris: don't complete buffers queued before
 streaming starts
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
Message-Id: <20261218-iris-gen1-fixes-v2-16-5eaaf1d8b652@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3dOg4xGmDz5Sq8Wq1BL1g30/xtfsE9FYh2gPCSkxmpk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR85sklkyGRXlhldIM2GImN052/Vnj+v4ysgx
 uY9MmIt0Z+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOQAKCRCLPIo+Aiko
 1dqyB/44625YOSmqFlr/TTXYb1ilDOmUub5qGLA1ZqbY/IupEwKtBawUZOAIX0ZdzrgDF/2oe1x
 TiTYxCjlbP4eNoreE49ZPm+beJBZZe0BTecFhNbSB7DOV3j3V/W8CW+uURWM7liJ56bW9rISO09
 DsccP+OY2vbBlEjzeSHpCKRWn+B3vIU/oYhUP1iNMknnyvHryfNKv16dUxGzGnWDsfr4Mhi1X1C
 +niSKNwdLnKz9bk2+0VeL5PidAwdLDj0iEmN/WK3YxxXkhVi1ZMpoI5r7yRbWfhrh7eTYFZXkhx
 Uli0IufhICQYmQHNyhzmZDttxb0UP5nnTLly26eYZryEKfx1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8EbUvaXC34t9
 3qghMA0/bVYSwGXXstlWfmauy5phYUONFc+NZF4mHbDwj/66qtv9+bz+X5q+rv5tze6GFX8XrSQ
 vn8yj5ahg1rDhPkPg0LJVHkpZoXaJd3JjRZbWnHFkGwDRbRhHhEsmQKSnlP20Jrw89O8D7sSgZZ
 WpuzEx/cLkICbMFX3XUDU4lSnppITt7kV9IG+28/joa8gkU6yhP6fSN5oEkbWm+RMW0xOhCSxSU
 V2DLCug2AhalTbmD40eADGzL77P1+4cYZjXC9aw2l0MhPixNYf6tENPJoINZ50BWgUH99wo83Ul
 s4EVaSj0saYSFsyGD+3W03666RaktZVzsCdlGEvE6iT/tN3ymGkYcSqCw8sujCULT7AFrtX1VbL
 zFJyhHNRku4rZLmc/UyPgChTluJ8PQNGhDmYqnm+E3BJN4/UiAi0Ai0aV04PbV3OPq01RwSOBKw
 J00KuFglaSezv1CK46w==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f66 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Nl7hDzQt6YNVkS3qEvkA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: QOkvCEteSvA4HAPF2EhHRV5kARPfO1kx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+Znh3sSgJGbX
 ZCLK62wF+y/57h9MubydOB7nssYwSuY7JQYg8AsD/sDgMFJBC39jWvxeaZaDae9umS3ZFoRmheI
 FcsIKY0faZFFIvRYrZatOA/3mpKWzbE=
X-Proofpoint-GUID: QOkvCEteSvA4HAPF2EhHRV5kARPfO1kx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

Starting the capture queue of an interlaced H.264 stream on Gen1
firmware triggers the vb2 warning about a non-empty done list after a
failed start_streaming(). The sequence change has already put the
instance into the error state for the unsupported content, and vb2
hands the buffers queued before STREAMON to buf_queue() just before
calling start_streaming(). buf_queue() completes them with
VB2_BUF_STATE_ERROR, which drivers must not do before streaming has
started: start_streaming() is expected to give them back as QUEUED.

Keep such buffers in the m2m queue, start_streaming() then fails on the
error state and returns them as QUEUED.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index 2e37d10899b8..e9daa3a765ce 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -320,7 +320,10 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 
 	mutex_lock(&inst->lock);
 	if (inst->state == IRIS_INST_ERROR) {
-		ret = -EBUSY;
+		if (vb2_start_streaming_called(vb2->vb2_queue))
+			ret = -EBUSY;
+		else
+			v4l2_m2m_buf_queue(inst->m2m_ctx, vbuf);
 		goto exit;
 	}
 

-- 
2.47.3

