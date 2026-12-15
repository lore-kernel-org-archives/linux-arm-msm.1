Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330317;
	b=r4z+UQkBo8lr2exz4tKxOuG/DJR0+9uIZ1lpNgFgZEgErA/Ijy5wLJ+64hYN5ySCSbj2
	 XU8P+h8++kUpmNPxLUnYzzhvOB6VVEvvNFbBFXTrc6Fflk8wXvaR4Qv7it9q9vcVenZmb
	 d4Y9H2g+Pl2MZjZtKG3+2VoPUbGpvQtpAGocRqak/kJM1GHwOGGGIsmzwcPaSM+nUuIL3
	 sX247Q0zbqZMGOxg6tOESA8+mdsQrR/RYKXzBYr/kUhHZAiy5tWCAwXk0D0YO50jShpYP
	 NjEy1mazf0l/yYXCLc0FYIxpm713lWen+caYoKMaFxOVj4PmJQS8o9rTX0kRMe16qWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=;
	b=Bz2AjCHjtntAyT/9tNAjDCKjBVXAovlJNl4tajpNGXU7y4vern+zDvGn7gUBxR7h717b
	 0bUo7szHx4SJBeLjEwVeVbHv2Q65HZRT7a9LvFU6IwERs/99YwCzJDOiwEteo9wtwXBWL
	 YppbkwN1BpEQa+I0HBXPV4AvERtXiurroHaWG4n5QiXJr2jsh56GxUjlId4EclNQ9jndg
	 zxzToMuKCUQ8POWfBtxb7S2yOBlZgZwDBW6dmeN5lKiEH6OawQH/kRHQ7BBN6shTUO4di
	 wQVhB2LL/3OPCOT7Hrnunwm4MSmPkLur4uCGs8jOdGUE7DbA5Gi/SZMLa90d53CHNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkguzN+q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QzaEhGlp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A561C606A6B3
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A561C606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkguzN+q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QzaEhGlp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAJeWO1465285
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=; b=ZkguzN+qZZnBlXax
	qN99H7SLqKlDNU6jTsjJeP3B+Fwtcm9HgniB9aHYmvQ7bWcve6DKMuFn1bCL3R9U
	/5muDspTyvPPdb/lBxzCyHRRITtB8YOvfcUoVopaHHygzM2NkatT5BSq7BJ4P3F/
	Gay1FNm0yGZzPD9wG1VEarhuy/8a3kvN0SBaqPDkgo+td5NPBxkr0/c68fZH46xc
	3oyyi1/XYwH5aoheZPUCkQQ8eltGqJ33E3nrQtMCXl90vw/BNQz3IGoR0vHHsSDx
	UYgRp0xBn6UuduTAdKLQyAUtuJ9m+I+E1GR/7iHa5p1R/gXittMtR0VK+29+r4to
	0lbdHw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41bbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:15 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ed4f0a7b0so10297891cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330315; x=1797935115; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=;
        b=QzaEhGlpz0Zys5hw09rXQuhfgX7EHOt7r+EJel2pcQTak7DQHMRsD0iAy323/EyBEW
         qJnN2pfENwCr9NlnGTuvHY7avpkGNytPgLXTLfMouob18WGKhQQ72jV/MVY9UvCf92tX
         R/kW3cDyz683JRb1vBk6wrLVd5deZjVAEN0VemgRP94fTZkW1K+6m6q3wat1aarJJzqS
         WMXbbvpG2ieqO5j89Z6pZ88Ve6Rsu4HZ0xFpU9JkPF5y0YmpVzaP4sQzNrzKqM3k9or8
         XGIiZ4GhrLKDwiupx+/oxRrNbX3qj5S8AKdVruD8tR2yFdrFFS+P2tmDWPTVipo9OkNq
         kPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330315; x=1797935115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7IyDuiHfsYAx+YGYwERbywfBeEFOsJdSIAbQKrFpIg=;
        b=tJRpnxFvXH1pigyUhGeB43uoUxeJ9Td7hILd/vU7X4rX1iVrI9Tb/jly1wRpLd8t2E
         +utKsDQP9w6utr8h1c/SHMLy7tv4ejfgHbRFAiOqq9HbBzOa/AtiwdmaeEk9RlpcnzKC
         n9gSSMCQE9hphPok0/i2G0o0i2TVZO8qauCl7RjulE3yqe5z+kFbP1RUMvTSY5CpT41R
         lTSz/I9i5G071eD5ZHst9UVWee3hvjXefXpa559gupAtb2WyRG1ncWIC2lXfdgcfT2Gf
         V/5pQrtFCzbU0t4WeDWMcwdkpixN9JEbLF/jmxmqoyyjdJTO8DvDj4D6dnH6e7Vk27DF
         a5RQ==
X-Forwarded-Encrypted: i=1; AL+hErEc53K5v81t0eTGMYXm37Oklx7hEiUsvgTGGAhuTQqG1PLG7GzoamaW/THJBg/mg/7xvZhe5BvXESESIlCn@vger.kernel.org
X-Gm-Message-State: APuU4Z9q9UCQftElJDDVQ7hScxvhmUAjhhrmwAxfqRVqJAUI7c86AbFD
	8cOyHYDyDb9qfIslyGcgA0ddIpTCFco6q3zKIOEEfxqaZhcUAZAegcxkVHDuye3I30pUMOKnkQ5
	0kUF+wC60k53sESavQWl/9mbEcLuQoVL2U72sL8o4TeU8/KRhRmyNCxHikGh31NmIP8zm
X-Gm-Gg: AZFdTZfy0xHTg//e2lZo+gcmczrtogl04twyNDYqDKHgqKvEpbaCbF9tTtchF6dWUts
	KlnQVc/yMe/PHX41LQYUWgnVTjADtukISivnQ+f/J9PiEcZmnblc6NHpTWp6ZHh+LlO5wyswaHI
	eFafTIcSmrEoyd59Wvmo4cS3jw6X7E3MILrXJEuJATt5Q0WWYeXvtID0V2tjLtQ4SmJnTmiJUoW
	/JEUSr0JVVt5sdYPnwNpXGMr6mAZtNkJ1i1qns0zHI8Jejz/ZnoRev5m8TcpUZDmH1pPHntJWUn
	LTZimNZZtBOeRQVTdEkXQOGgStSs3FzCDEjPa+HqRMboO7goSPYQ1JENshrN27G9BhMlTvmPHeN
	/RTzlbpMgRVMQYRUgqt64SXLDjJDK4MnhEVh0xd7MaE7SFIkcaAQPWDu+VX1tsQIK9FQk5ucrs8
	W/eS+V84EKOddcZUvDMi2ZsfkygX/6E8hqy3igYA07QwoAXZswORhlQKOE+Q6SSTnpDeKcMkoTe
	TpxjM+6wwlQgwrAaHKlPliPFfZHu2UJXwdqwGs=
X-Received: by 2002:a05:622a:e4c9:10b0:55e:dd6e:5e6b with SMTP id d75a77b69052e-55edd6e5fb7mr101402431cf.55.1797330314760;
        Tue, 15 Dec 2026 02:25:14 -0800 (PST)
X-Received: by 2002:a05:622a:e4c9:10b0:55e:dd6e:5e6b with SMTP id d75a77b69052e-55edd6e5fb7mr101402181cf.55.1797330314167;
        Tue, 15 Dec 2026 02:25:14 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:12 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:00 +0100
Subject: [PATCH v5 09/15] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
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
Message-Id: <20261215-camss-hw-ts-v5-9-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21158b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=q_A1cxkaZBfKfFhyi8QA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: MVvhLkrHvR5ML3q_LAMeggUPooP7gsBN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXx529+ZsnjtgJ
 3AaMpqo+GDvrNPqPcFyps1OnEFBc4uAPpu5MqQnbJ4XMnR9i+zs70uZxjqNGEuC9UGBNQhJIVvY
 BEDDoXjozSlldtWAsciveeHzydw+rAUmXkqYeHHHbbOQla22lI0FwWCtdskfL5onKuvScT/ZcqO
 g0Uz6TRduEgPMjCQFHTtmq1k19Xv/IdPM2ktvsOVlVaUfKqHK6Hi0kuMxwH11bs3D1/LFw3WPNL
 309Irr1WYYUXaT4XUc3lkJn1/6g6YDogBqGQzBOkGoRkJ/JW1No5GhYllYL7LGPA/5IgiGKLvCj
 IVs8kZfHBFB7Uf7KZRgqxotQPsqXfsa3Zzhu8PEWb04aKuYNdknTSG9Ja5IaDD40XfCBicCocvg
 OqUgJdgK6w13YRXABYJMrl5VH8Pxv+OZFoSYZnfXxT+hEV+0DnVUTpInVUvr2m68eEPIeHV4gpD
 BDyj01ZV9sK4/ynjzpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX8CUiqjRiNynz
 z5H05pleVtfmMZb28aC5AcZSnpXXGywpHvwIGbIs0T5JBkc9i8CNNLuklqUcRuz087OZijPZ9Pv
 GhsjxriYeb1t3jQ4nSfL56uGbKoUA74=
X-Proofpoint-GUID: MVvhLkrHvR5ML3q_LAMeggUPooP7gsBN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

On the SoCs whose CSID can track the start of frame, the buffer
timestamp is taken when the reception of the frame begins, not once it
has been written out to memory. Show this to userspace with the
V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
offer, it is defined as the start of the exposure, which on a rolling
shutter sensor precedes the start of the readout by the exposure time
of the first row.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 2 ++
 drivers/media/platform/qcom/camss/camss.c       | 6 ++++++
 drivers/media/platform/qcom/camss/camss.h       | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8daecdec4636f91ae3153d5c9ab70d32..1c07af98c9b5f19ef07b52bec0f15b50ee69a4c9 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -717,6 +717,8 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
 	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	if (camss_has_frame_sync(video->camss))
+		q->timestamp_flags |= V4L2_BUF_FLAG_TSTAMP_SRC_SOE;
 	q->buf_struct_size = sizeof(struct camss_buffer);
 	q->dev = video->camss->dev;
 	q->lock = &video->q_lock;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a0c0ae49ce2b39b10268369e1c824..3d294465e973a62d57816b176bb7e141cd740cd4 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5157,6 +5157,12 @@ int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock)
 	return 0;
 }
 
+bool camss_has_frame_sync(struct camss *camss)
+{
+	/* All the CSIDs of a given SoC have the same capability */
+	return camss->res->csid_res[0].csid.frame_sync_en;
+}
+
 int camss_pm_domain_on(struct camss *camss, int id)
 {
 	int ret = 0;
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..5a9feb54d6cf4c8f06fa3c5338ee1668f290e4f0 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -178,6 +178,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity);
 s64 camss_get_link_freq(struct media_entity *entity, unsigned int bpp,
 			unsigned int lanes);
 int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock);
+bool camss_has_frame_sync(struct camss *camss);
 int camss_pm_domain_on(struct camss *camss, int id);
 void camss_pm_domain_off(struct camss *camss, int id);
 int camss_vfe_get(struct camss *camss, int id);

-- 
2.34.1

