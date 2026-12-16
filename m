Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422219;
	b=TNWZdHGifjOY2IOgvOfNzzIGJKJVI7kuqb8y6RMA88qsMiu3CiB3n+P7QRq2PhKJ+fRk
	 70V5UuG+tXGssaM2E1wd/BGPnUvDm5uhRoTi/JxODrUwKtj6PQHOeYltc4nNfLTAMp7Cm
	 bPguaDRgJnckdLy8XEmtx9tHVUXCV1FU8J5CXbNhn6iBV3PGf7V8dNcahEZ2jAF9W3tae
	 C1eMQDqc99k1ypmDuoBHMg8XO2lAC4S1D6MAmhy9ywujYQom24U3RmXuT7Yr6Tq2Qn/Mj
	 yemKx1BKcnK/ODhN1q1nXnQZ6tybHj17Zi93Dc1f2LzEeBOQcbJeKgOEuq/0LspJ5fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=;
	b=EPITXjnhiKJVpc2xfNW1XE5JrCLdQXnkLiMKR6MpiDJhjD8JLTuqhYYYZ9tXdY2DqkR8
	 D1ta8ZDaJDu+s3vKpQzQGKLX7lD4BlBnKnn8hXA+MWrILQPBnse2WSlq8gCtUKEjgGkk7
	 2cExwIYV0T5BPkcKVPkYGicewD0tvmlMpxfTJu3hj0SPdG8Y5gMERZaFph7v2mAhDoMHz
	 j/Jf4ZIJH259IlD0rcg4TxRWksd0fbXO0FIXZ5gaeJoiNvgJcYmbnUtgyTjunGWdnbH93
	 sFbHgCBymRITYgfAExeTuTw1hUddobA0BDWWrItJ1jWhx1tjrGbVA1OZ+p5t/LJ7fcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLP3tcq+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fj09jWM4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335B1606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLP3tcq+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fj09jWM4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavB7102031
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:56:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=; b=SLP3tcq+UXN648ou
	W1e9K+Wg2jwSRcHYJOmlZRQRHabJh6OU+5ZnypM6Gb1wS0GXc4X7JcTwEOiO+NZl
	6LVaPZrxcKvS7j/LHwdRH7uQN2iGWRtmf1zhRQRO9hCrVXSjqzifWasct5p4vuZN
	CcNHeLYlBXTnQ48+wHKO02vmwmO4lzPgtaGw+B6pZM8qZgdOoo/ldfaXpZkRDmh4
	f+YGYqtL2yoh284uOyqeqDt7C5C6UcpRGUplZ8OWALgqNvrHu0Swmg4P8fIpbyYS
	pe8iKEO+UM0JlihfrwHMi9LmPxfiWrOfxtWJjNfp2LjbbLbUDK37kk4d2BtTwWrI
	+FeqXg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsr7eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:56:58 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so33564461cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422216; x=1798027016; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=;
        b=Fj09jWM4iAgT6CCBRvDQ+oPratlF2BY/UEgfVvSrygbpcw6+HsrH6QcsAFcUcFXoZz
         O/V/pgilce9bC9o7499e8TMdeln3BFxgxgtbvpfQzpZsdw9WY1u3hwwBvjYLZsI8syvO
         b9oVDbeF1RUVyz+3HwyDnhZ1BHdojERi9bOYZjrfdfZUWs5nbB1io0e9jyXRF4r9SUpH
         pOJ8zGJRrB3oyVdjzrgXHPym00ny9jMYVp7iHltpbg+/icbeAea7VKT9GEQFkKjOE3c6
         SOVq1TnXfk9z/BEexYzDJxAmXsHPXNl7ry9Q6F9X0Oz69sL1AVanhEvHW/xoHM9Hwpl2
         rpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422216; x=1798027016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYk8BVzZXd+VQQg8TGRnVzXacnKZ9qMDMq19na65lxw=;
        b=ZX97NQRqcwnHWihNfCSzu43FokMKRSwYGPqJayVj6nIrP3oiRxhWNcRAVtEaLXl0sl
         KUxhqyaeRw8fJJ1LDJv50g24YdohjW4lbAB3wZ+Hl7Ksigeeq9C0O7n8A185PML4HUDQ
         yHmjcubdfFW0V2wSg+gXW0X5I1FtSrnuXjL5YKpedLNqG5nldnPzg0zGXl0f10fApRBS
         KDrtG+CifLMadJ2VmaYq19XHhx59Xi2BVKpYMPf3NC8yK/5XfQnPLXvpBR143nCCc0qb
         ZQ0RJNNcHcRYURawsSNsIaTGTDoA8pdkot7Y4UsN6+TU72TRwcBr4VGt6OltI1cxxxY2
         fODQ==
X-Forwarded-Encrypted: i=1; AL+hErG/67fSxb+RW4w4Osfcp0wtIxnXSanypM+S7BP4+fmUYaaCVAoe0fGyVRddJUJaDsTymmPw6YXe3udRbMvH@vger.kernel.org
X-Gm-Message-State: AB4q+uEqagNN+gjphXO2plPk18qHQD8e1eyvPAsP2wydupbvI5CgQIhq
	lIvHoW/o0QhExmogtbigK8yNXDyicepEkRWRflvrMCSHpZH8nUz7BuTVcXwn8LQbHzrHiXXqqVL
	2Rib2xkG773r7HMUCZkD3nme6GLsEGSlzIJuOvsrJtsJsifIl3b5RISr1d/im5QMLl9/z08U/mX
	8T
X-Gm-Gg: AZFdTZelZPTs0OR0pRmBXZMXVYlYNrhCzvDUxyv+0JLS/X9a+Mn7+I4jxabFLDybFLA
	kn95cHANY+v6gHQ1Mu/JbUQikmySwSkcJ6kFtuEis0wzsIB2dP/O0h2wQDZGBL0MHEvxK/TGi27
	6ngG8yyyr+kP+dTJaZtss+MBwL4+oJ64fIlK50WS17dzs5sJWiX+yzhiTzzo/HFx/3f/LO7lVxi
	5ZSPht3TFqeyHqa/qtB45G6pcDjwLeYR6W8ZhxdLIIuzvWhqisYy8FJpz5e8IhGIlNdgbNdj7Jb
	jEieFT2CRjH+nC4y7+6TFgRtx0xZMGCSnX/oHZAr4RTfjDcgCMW2rMIHgZq9ohkiJ2q05Qs2ttj
	eTgYkgwqXYArnldh7I8jleiaxO7n77NWZIXzIXdfGtdw9hVBdjHKNFuItcqtB4WT5iLeV1eSMn2
	bGSUKhaZ6UEkk3kir4frTSQobgoX3lGYScbPbk0UUjWgzE4WRRzppBRGiQvjduFbTpDBPON//S
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26528171cf.21.1797422216350;
        Wed, 16 Dec 2026 03:56:56 -0800 (PST)
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26527961cf.21.1797422215880;
        Wed, 16 Dec 2026 03:56:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c5c9sm1167706e87.51.2026.12.16.03.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:56:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:56:47 +0200
Subject: [PATCH 2/2] soundwire: qcom: decide on clock stop when suspending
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
Message-Id: <20261216-swr-qcom-clock-stop-v1-2-7ce09519540e@oss.qualcomm.com>
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2701;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IigHFnGhQf+44oaJdWnByiUijwXx769VnAjXR3naVR8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInyDeGY8ze/pUMp7qw81xsFOR6GrYD0kGA12C
 DKPGx5EsS2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8gwAKCRCLPIo+Aiko
 1Ze6B/43O6fPhJxNPu5pSDz4U9fo55tSD1lHe+Hd1tY2FSHnGzkh0LzvHIkdqsd2IenNm5jLz0Q
 aGMSywX5eNoMZKO0hRHx0U8UeD3OXH4+UzkAMYGz3apHoXAIwpFloxJZIC74jfZZVGuFfRmUpVi
 hinaae8EYS+jcx5MqcjBrw0cx0SqIosMQoO0kJKhgIMIMc0Lk+L5DWBhSLHpsXIGe1ygCzE1qDp
 Rzon9HrSHfyyhh1i4pTWJWMplWc8QQ4/fAs8ZiFoCy2O72wUYbhnbxLGTftg+tXSUWgFKcC8c9T
 HrXYp22J9Sci/j4IE0XgO6fXNqmWKfph3Lk8/q9JBrH725wj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b227c8a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=MvG5ibF6UzVDhN5Ox40A:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: 9e8CEqBht6-2z3IQEfkNjg0ipuXfax8_
X-Proofpoint-ORIG-GUID: 9e8CEqBht6-2z3IQEfkNjg0ipuXfax8_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX3ZefMNADISTZ
 bpRFe50u8X3PK3WlaLTpy6BaItMvLYb+l31OiZFwFP0RXWEvs3xWgpT1gozg1oAf0HG9vHf9a7k
 8msB1yiuxBSd9uxZ17A1Rn7tdlQlGx20GfhqKXyIX5qIEwLR9RklUgLjOjA/LHXmvswB3MvgSJJ
 XvqoiFddn3aftBElbrORCRs9+LvUlVP9/cbuJbuYKF9BKhULAXbOl1HuM76QQEZGPvjoPM46X19
 wQnfioTp5DJCjcaJp8tmtUfZ8qHf/vU6raABfF30nIrY/Ydkit5LxDFpf3FMotGO7ZvQ8EMPWuK
 54N6sAUYFk26Q4Xr2U0kfRPVtBd3ODfwMAQ1tIDaaOUYsIcWNMtN0XTQuRqp2W/PmKPBdhFkcUd
 UWnVCLy/kujIdHJ97xI2b8X13KsRYgfAZ+NV++54eM03mG4/KxAQhU29aD85j13f1yLdCfxq1D7
 shTlbW2kB5z8Lo+qOIQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX0TxxDfX5eSHI
 XfoyMzWxwnw0bz6LwexrEKZ9XiWcgySsgnA15qhXV1t1b4fbTqOr0YNcjzQxGMGETUMgsedQQbP
 NsPJeFElsNuMsrVB85td3efFOs+25s0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On RB3 the WCD934x SoundWire link at times stays down after a runtime
resume, and the WSA881x amplifiers on it never attach again:

  qcom-soundwire wcd934x-soundwire.4.auto: swrm_wait_for_frame_gen_enabled: link status not disconnected
  qcom-soundwire wcd934x-soundwire.4.auto: link failed to connect

The WSA881x doesn't support clock stop, so the controller has to be reset
and initialised again on resume. qcom_swrm_enumerate() works this out
from the last device it enumerates: it clears clock_stop_not_supported
and sets it again only if that device declares clk_stop_mode1. A device
whose driver hasn't set its properties yet, or one that isn't on the bus
at all, leaves it cleared, and the controller then stops the clock on
suspend and resumes without the reset.

Decide on suspend instead, from all the devices of the bus, so that one
that doesn't support clock stop always gets the reset.

Fixes: 4830bfa2c812 ("soundwire: qcom: set clk stop need reset flag at runtime")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index a7457cbe961d..c695393fc204 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -776,14 +776,10 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 
 		sdw_extract_slave_id(bus, addr, &id);
 		found = false;
-		ctrl->clock_stop_not_supported = false;
 		/* Now compare with entries */
 		list_for_each_entry_safe(slave, _s, &bus->slaves, node) {
 			if (sdw_compare_devid(slave, id) == 0) {
 				qcom_swrm_set_slave_dev_num(bus, slave, i);
-				if (slave->prop.clk_stop_mode1)
-					ctrl->clock_stop_not_supported = true;
-
 				found = true;
 				break;
 			}
@@ -2279,6 +2275,19 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static bool qcom_swrm_clock_stop_supported(struct qcom_swrm_ctrl *ctrl)
+{
+	struct sdw_slave *slave;
+
+	guard(mutex)(&ctrl->bus.bus_lock);
+	list_for_each_entry(slave, &ctrl->bus.slaves, node) {
+		if (slave->prop.clk_stop_mode1)
+			return false;
+	}
+
+	return true;
+}
+
 static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
@@ -2290,6 +2299,8 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 		return 0;
 	}
 
+	ctrl->clock_stop_not_supported = !qcom_swrm_clock_stop_supported(ctrl);
+
 	swrm_wait_for_wr_fifo_done(ctrl);
 	if (!ctrl->clock_stop_not_supported) {
 		/* Mask bus clash interrupt */

-- 
2.47.3

