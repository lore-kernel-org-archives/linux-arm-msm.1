Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316834;
	b=rI4SdWlc6mg5N/h69pL8w/f8qZKaktdVsANfWMPxW4PyUaEemi/gMTxfmrJjRw0iTVct
	 4eRWKJW6Z7UBAkcm/Vr4vZymLxUqXsXC0C57jO4rKT44StrmCxjZEmz/8xDJY5wxr4zF9
	 LmwXYIsLoRNuvjWbAXKrgz9zWnKTtidYnArTK53NT1EMKeqfmrzPWhwdDlXa/qxSvXFoP
	 0Fm7Aq/jY2j+nD/jvl/fEtaJ+84krtVTQNyhMssJz6ICGMhAx8JW8/V0pstdy6FF4HqHs
	 RxO5+ji0/j97EYwmuVmVcL9332SwlqjMyoaSlrtqzJ7sBhIpz5MFZ6a66CvCtblJa3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=;
	b=HD/6STlsnsjbZAGfb48Bp41a1/mX5rvjLslUUuvsiT/LCBJwOJzRFE9SQ2bRxDcNmpNx
	 prkUoh/lABm/vZ+wS6NBvYawjPwh10e4M+zwWDenDPdiN7mAVIrhGTQHPG/tSFFWbPftg
	 Ve9PCVRnY5oezdJIFk7xTh2WFxarRwwDcLIgpgIj3+kYwRU/fSayxGWQzG27tVOfm0xMK
	 TOuJxDDqMqBTMPql02QxXHopWnczoUgxsYwSngPAA9HGKUrigthm1NIRoLB+UHN2JmjHF
	 ZxidLSg1Wj9g0ZZP1+Cqh+glskCB3fiCouimvNRKn8/H8xTcIkLfjnmfF/m+x8DXnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJR0X8jI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SX7bNzVS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A6E60A263E
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A6E60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MJR0X8jI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SX7bNzVS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmfS42625449
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=; b=MJR0X8jIFDFY+pFF
	sDTrPQ9ceRuq+iQcjxjaITqYvnR7xP15BZapj2KIIeNsmn0JwQ1631Skv4YYWU4b
	auVFUe2PQ/1+UCGuwLbEPmEKbrorJHwHZAscawO74zdS83jdXX1zVcLqTXbme4d1
	9nz5ORGN+fnROrTqXCLnKF5cvof3bHFNBAC2utMjaluf8uZioZ2tNaCX7Kcly/p4
	xsbYAkxFRnqqmzwyV8VmxeI4BSYq85rERlAdu4KEDF3mM//zWlwg/lAxuB26Fl9J
	aZLX78CmNIKUrNNiwc02acW1QIkj6r8uw5pOVyHqtR/q8h4/Mp3zxl7XTsQR5t0j
	AEsz9A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2ajr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:53 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso19462137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316832; x=1796921632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=;
        b=SX7bNzVSsJFO0WGd/Q+zypiKWhoMN8fGVhLi7N0Hmq2+y2QgZmjoUtfn+D2AhyuOrG
         2GxbAIbfoCLFbCLrecznAXJZGnbQWKk8hO1EjS513BKuq+werB48bhbkyLb5u3chcTXC
         XxD6A2y9g7Y8v4ArP2P8M8ZvogiDRTRFELFix3st4rhYE81osxOxaseOWwguu1HP0PVN
         +d2V41UgH3hLCGbU9X1lRjjP8EPSn/PYUexTGohwgBIbWMTTP6tvnpCYbEYf07bjmb2X
         r9fwUE8IlbIdLdtvC+vb0nzG/yR7TUEn1BFNbLvDCwWMlxtOpOATS1ydLqUhsSJAOQTr
         tyVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316832; x=1796921632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2jRSMzTbrlhz8P387xOxNYbvNBDCXoMZtXwpUfZ168M=;
        b=OE/M8FA6v/WEFDUXuFEI3VR8Ln5IaxcZCYdeB8IQt/II0tAVkXztuvhA6Df8Msi0D5
         Zzi4aMDC7ybKPwoq21Q/MPWYtMirnbCx06sCuntEtqMrEVLA42d5ViOJ7He0GEGuhvIG
         pUwqCJyUWJdM+MYJEfoEAKSbOFQtgHW8QjxcPj3wyFhpH9s+7UZuQwJqa/vI175xfl3H
         o3rK9nGJhi0OlgeU5iUQmx4S4x67bfUDpSmxGw8CErAzp3HLON9SJU8wK0W2+Ae+RD3L
         p0tQnX6eiBNmWqh+zjabdw1FJegDn+QygJcflLJfWqjwFXH/YqODEeJFIZRk6mzJAahE
         GTGw==
X-Forwarded-Encrypted: i=1; AL+hErF2u8yM6d/qLCfHwjhkCrLfeo08hdsXzBTWeDpvQD55oKeXPcKaCInmMQCtoKB7vYM9orq0EjyPpYny66Wh@vger.kernel.org
X-Gm-Message-State: APuU4Z/9jPEDRoykKVxzC4i6IlnqSgrmouzWnzprw16coSn84xyyj6pE
	jfX+jITDZUOwvUuN3B7Oj5US3XeAmqjLvhJoc7BXuS+3W9Gn94W+NFclqeDCX+h6GLSCt22AuTH
	vOtypIsTUdYunEjRtkt/RsBjtkc10TiMlYEjJKKifG0PaZIlUItVK0U510aInl2DUpHHgQuee3V
	G3T4I=
X-Gm-Gg: AZFdTZcuXzz0TB11umbWu1CoLkm6Rk3T7Gi0ZUYO7P/Lr4UrmjkcAPKj92L8y+Rlr/J
	0ros7wJt62e2g62oxD2ZGjnNBxKBOVA06SDHHmuw6QmzfhO5jz8aZKH2F5YeLEwsgD5vrDGfXzS
	QCws6chI1zUAut6E/RYcRk5r5hc0Yt4IvV1RVOmpqf0Rifa+6a+pmsIcm2vSFBM/zXSLxEX2SuX
	aOPQfBCbD9zteEaAVSbfBAplhrtIggpKP1kYXHj1juf058RdsJb91J14HwfhoWz2cGEM5pVnr/Y
	M8+O34YvhjKl36vB8H9dABbCu+4+BhLSjdZWAhrXRAttVoTGKIjLuVupTT3Y47cT7ufKHwZ20N3
	pR/xcZsvreWurUYJbvSLzZ84RsJPPJvWHrQ9+Fbk2O9e5lBr+zFR+BXi8vyDzAXHzMsCJb7j3bq
	PFHRiq3pQqDs7XVTIEtLf7jLzoeFJLYu/8ZMJWZdUc4/Rd5p3nrrqgMsexjXRE2EonVRtoepji2
	PtE836ELTeoru57GTpPALDI08iD
X-Received: by 2002:a05:6102:a52:b0:7d0:9587:1b99 with SMTP id ada2fe7eead31-7d71e344b33mr29413729137.0.1796316832450;
        Thu, 03 Dec 2026 08:53:52 -0800 (PST)
X-Received: by 2002:a05:6102:a52:b0:7d0:9587:1b99 with SMTP id ada2fe7eead31-7d71e344b33mr29413699137.0.1796316831948;
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:51 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:44 +0100
Subject: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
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
Message-Id: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXz8B/vAtzw7Bi
 cOI9CJ633v83VOyhixRUBzc3d4xQXo9uuZCiSq4n5Qf7j6C1rnM7HLIE+8CYtgmV7q/AVO0e05s
 S2ViADHLCTI7qEjDW9+Ld7E2PpCFbyJz3WU5Uf7JlFjCaA7N+sAPAA1s8NT+fhwgfDFjqDiDc0M
 uqtouRHFOSlhopa2T+M3XQ4xT1UBMP9bckZN3qDtqjdS+DzrVCfIedfdzw9wyfBnU0t/ThaOB3d
 U2TD+U/e1QDL/x+e0gBD4F1Iqgd1UH1+7PRIONW4BzcZyvrKbOJjWDlfMGkJ00VbWfy2IgWBnuC
 cGGEs9eNHok1gQtxHUr5ZVrL1POPL17vMbriBFr1rFxMMJlu1OTp38nnY+BOjBXmYBFAmaQ8+jf
 O1hMvmz5N7/MArbNa2CQW/qHUdqhs8+FTpA+cBdW5BzpYY4dqiozHw1PhOun3iaj9v8MA+3/dvS
 qC/7t1hHKeItJ9LwZvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXz16A4pLbjHW1
 8r6bTvf40OjHzQguv6v2ZRahAGMOsLRmdwJvTuvJw43coOtmCgb6TYyBLuzbouej8hf2GFKKNra
 FDEeft4fa+K7dwWXZHTN0Rvn7rJ2RtI=
X-Proofpoint-ORIG-GUID: W3dR38pyrAdA4-coAUsk9F8qByAOTRcd
X-Proofpoint-GUID: W3dR38pyrAdA4-coAUsk9F8qByAOTRcd
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b119ea1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=uxdOUlAlRnt6KrNjghUA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

On the SoCs whose CSID can track the start of frame, the buffer
timestamp is taken when the reception of the frame begins, not once it
has been written out to memory. Show this to userspace with the
V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
offer, it is defined as the start of the exposure, which on a rolling
shutter sensor precedes the start of the readout by the exposure time
of the first row.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 2 ++
 drivers/media/platform/qcom/camss/camss.c       | 6 ++++++
 drivers/media/platform/qcom/camss/camss.h       | 1 +
 3 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 5de6ff5ecc76a2863e536fca1c40ae6b2de6dc0c..4ce87527b9b984068f5c9a9cc3bbdca645cff1d3 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -698,6 +698,8 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 	q->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
 	q->io_modes = VB2_DMABUF | VB2_MMAP | VB2_READ;
 	q->timestamp_flags = V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+	if (camss_has_frame_sync(video->camss))
+		q->timestamp_flags |= V4L2_BUF_FLAG_TSTAMP_SRC_SOE;
 	q->buf_struct_size = sizeof(struct camss_buffer);
 	q->dev = video->camss->dev;
 	q->lock = &video->q_lock;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 26e3f2aa3ef2485e0486eaa89f93b804926b6e32..e60aa29051e71cd70bd3564a01655251ba2f37e6 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4839,6 +4839,12 @@ int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock)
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
index 8154fab54f99b12456cb377dc4ddfcadfcf8278e..da1095c436323639bc0fda5ebac8026a09565108 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -177,6 +177,7 @@ struct media_pad *camss_find_sensor_pad(struct media_entity *entity);
 s64 camss_get_link_freq(struct media_entity *entity, unsigned int bpp,
 			unsigned int lanes);
 int camss_get_pixel_clock(struct media_entity *entity, u64 *pixel_clock);
+bool camss_has_frame_sync(struct camss *camss);
 int camss_pm_domain_on(struct camss *camss, int id);
 void camss_pm_domain_off(struct camss *camss, int id);
 int camss_vfe_get(struct camss *camss, int id);

-- 
2.34.1

