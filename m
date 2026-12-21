Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844461;
	b=V14qzcnbx4mLMgFMjhG9PuWQwwwq+j0JGxhJUrTeDyczySMJOHv5sQsEvvi87DRGXKMf
	 4vjasWcQOL94s48rlScsDl6/ZkxtdvYjrPH4neF4uVcBylsgdPjgjbhqRWevmyQY0Lis2
	 loBrpsG4WqSBfoiZElFP2PWzE0V8Gdsn/c32GSgmuPMiPMGQX63ZwIjnWw8xwbOecw3r6
	 5VSqSsQIZKTzSiMqmipmlXe5BBgrK1BhxjbYLWCKTPC3k7oWCh/AVIcIdqBclck9B5WF9
	 lYclEHlJhFeFSGBVTli5THBhV63JBZ1cmUDUnbtpP3XXz1IueELX82ngEPHGZXQaV+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=;
	b=XhjyJPMf7ZRop+cHeVNg4gx8FB5YKspjIZQxEl8ibwz07jaKGL8FUTFNV7q6MPEmw3F9
	 QTTrSzrut+h/4q7L4OSF+DrrAPI04D5Gx00jvtT+s5sfcc8oLaFtTXuhtwrtO2IqzyHhe
	 Bk8Uif+JVPlVoRhJQ/LSKJeyPhvmddrLBBkEWJSrUYkU7uHGQi6x2+svBUeE0PNyaPUk6
	 2tdu8hVKxvprudI8d5POisAwnLxwXmqXO12jQkZp0WO5lRwlqY8SgSEoPVLdl4S0idNeM
	 VdCFNXM2TL75WRO1M+qiwrYtUWN3OAZv4jQSUGfTdZREDd7zjrAWmjmglGte0mxDmBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVjWqpFN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IKpsqn/s";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC45606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVjWqpFN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKpsqn/s
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pWo01847099
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=; b=ZVjWqpFNUlf7ad4q
	XnRKJJruCnv6D0FSFuTXfUZlWJpXgUd4WHNScVQHxmBfR10rMVJHRdlttJRAOJlk
	6zFV1NFQEZywVR33w2jr/kBKQVjl9LZwrDKqc9MDVNAVsWTSu+RRon7ftl2ZjbXp
	DI5YGTinsz+xQlGFu+fJkCRvT9ceyP2JHrJJQmuemTAlR4FHtw/X+5Hy4lyq9OwM
	LxUM3AOmOtJZe+rMFdbMV8qJjkS25IkQjzzW9lz+gcOR+9FClrcadQP7sUF65pzu
	X458TCTQrXt7u/slYKSi3UddcnQ4fGx8Id+N2UeGQh1SBLceXm6DX+GxMf8zULmB
	BpCmcw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8hg4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:14:20 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso4388805b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:14:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844460; x=1798449260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=;
        b=IKpsqn/sRZyLpA+gZ/fPSAYF5cCpyZieup470d4nTH0xNwwjLJObXycxKAEx0uHa0Z
         NfNhbmOfDdD+jriMohQPv4/RQ+0u23JGWkci5F9X4/NkjI4MgCOCgDf6bFpciwshLxAv
         G4LkHESZE0IU4gFebIi8y+zMEBrQi+bexf2L8W/vwmXhwORMgwcnQ0lVXpKn5I+XPNZr
         yVXza6kxWzIPVoPVlrNkR3tzsq+O4SOkTnv1dQtq5uege4ZrRgqoGx+SDVUYI3p9qv8G
         IrmM4AZONKRdvskMsxy2tlmdn7vIBN7JBukeggCHGDDYcl7reZEWV5YwsbCY/nhzIGdv
         axVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844460; x=1798449260;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D69t7V8epmo/DTRlsHvvTyV4ttgbngIGZgRWTPih/do=;
        b=pHsFCjewLU4e+SooBHMeKgYK/pFdM0rVo2jmj8C/KZXkC3mn6kZrGArdTvYUf8hk+Y
         apUKH29PPSlIsek6SnhOoS854HM58ALOcq69wqBQuykdmVDHL6eGYFixv4VX+5MJawdt
         Cw9L+tAFFqqG0ZeP92w6smkjoujiHhvKuw8anuceim4rdIpCnRD7iqu7CIIxvZ5r7eWO
         Xmm4md+e5pETReYI25PgP01cgGMQAKqCYjcd9pdUI6U8qPhAags1c8FIgpyQp2LZrXaj
         3WREa6QjR1AaJ3wLuFeTV2SU8BoXZm10GwldxqC736EJ91Wzm6hkPZE77AUzFk2N6/vz
         4ncg==
X-Gm-Message-State: AB4q+uHvb/F+MevtfI/ZnTouITTwrUJyuqN0tmg1kxz+wuvXgeULEmoN
	3/o7ByhURhZJdzy2zpiH6Vmn4BXOkbZYzEQPm2jBUswIG9jm6KAFk3Nn7r5NxxmN5LCo/zzZeB0
	lRc7oedVhY2iz2V/Ll8MlhM9aP2FeuSu9ABmqMHwEdBF2jhT859LCzZ/78zKmSq1raDhA
X-Gm-Gg: AZFdTZf0AnIixm/Ygrizt+6u1hxdGK1Vnhaowb9F+a8F/fhdR+x7YeNtm1t4RUFFwtT
	9kv/MNg9Il62wQDAgsIP5XWiXusd3EjEP9i4u4+l5EaEwVBQHJxw2fHS2b58Ik85M7j3r8F+etk
	l8YBbX2eoh3w9BHalqaxOdB8ZYs6ADOT8WjGiHs1hzVYda1ggmCd6Wv3QNdBstjpZV9Rrm9M3Zn
	CU6PVMyIF6AmFVI+kbDtJPOuZ/Ho/a+fsgeLeBKaa0FLQKtL8YEjNPXO97krITxc2dSfuvSHiiC
	lAJGqEtE/ndOFrTdvHOE8H8LfBnotysO6uAODkolI7ffmXGKwJo6YpAzS2+EnW03j5QCTTbxoAt
	HT6kp8ynhh7pcpKkpfeJzjayVF4P5hKvmiUoohQDmi60QmGhnygYiTJEGo7pwrAPxUpxe1bN+n5
	HaiQGuWz1qdQiXbwAqaZkpc2KkOPu0t2o1ofbg
X-Received: by 2002:a05:6a00:800d:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f2461407b4mr4087973b3a.54.1797844459799;
        Mon, 21 Dec 2026 01:14:19 -0800 (PST)
X-Received: by 2002:a05:6a00:800d:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f2461407b4mr4087956b3a.54.1797844459351;
        Mon, 21 Dec 2026 01:14:19 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:19 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com
Subject: [PATCH v3 2/9] drm/msm/dp: free the audio structure with devres only
Date: Mon, 21 Dec 2026 17:11:30 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-2-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7LWOIxhZlk4a
 6fgjfBvZ3uQzMcT6n6U1r2FgMkCBcaUggu1UHqg1W1PI+C2GjGtmMmbgDPoTdq6ePG2YLDQnVHQ
 pIPf0giZ0dvL40qIKiMSapayMhSuN50=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX53QFTGQSQlc6
 Xm2C6eoOyGmQhEhmh9y2LM1HFj5MXuJj3+3VO1c5vlewyWUTccOQ4iGI8RXsD6MrqBx+jflL9Hk
 1uuL1Vmb1wTNd8or82PUQpPS5bllaNHo9K0HvAET1M1VlloGMaC0l48DrKbYiE6bbP1ZO9RgKWH
 oOS8CcCpKAzz4L+hE3O26nDORRyC8NrEDWQ5OKmHh208w28EmnZfVzO6vFIP9lOSI7Pftoiunql
 vIwJ3LLBS4LL+wJuQ06rfd9/1jBce4SHHR05A5TDbC3ckS46VKXak/HQNFmPJ8Sd2ZBE5A8uflO
 iWldutLVRiK0HMF0IagsshAM8CYZb/zalgfxigTWOcg65scNRAzb0A3YWcHa/8pHyS1R4U2xEj6
 ulwH+xKKqY3QzPSAZLezMPiszsft0GRnqrJ71QIJTlkaxAwsCk9rayh1rO5mtfOz+CEKHGcKuR/
 Xn3ReTJX4u39y+MBXaQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28edec cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=1qm4Nu0cj-x9SBJdulgA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: Hqi1iM9Qzsm_l3zUjCsFXmkngOdiL3UG
X-Proofpoint-GUID: Hqi1iM9Qzsm_l3zUjCsFXmkngOdiL3UG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

msm_dp_audio_get() allocates the msm_dp_audio_private with
devm_kzalloc_obj(), but msm_dp_audio_put() frees it again with
devm_kfree() from probe failure and remove. devres already releases it
when the device is unbound, so the explicit free is redundant, and it
happens before devres tears down the eDP AUX bus.

Drop msm_dp_audio_put() and the now empty
msm_dp_display_deinit_sub_modules(), and let devres release the audio
structure.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   | 12 ------------
 drivers/gpu/drm/msm/dp/dp_audio.h   |  9 ---------
 drivers/gpu/drm/msm/dp/dp_display.c | 20 ++++----------------
 3 files changed, 4 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 4828b4399aaa..16bcb2407d39 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -363,15 +363,3 @@ struct msm_dp_audio *msm_dp_audio_get(struct platform_device *pdev,
 error:
 	return ERR_PTR(rc);
 }
-
-void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio)
-{
-	struct msm_dp_audio_private *audio;
-
-	if (!msm_dp_audio)
-		return;
-
-	audio = container_of(msm_dp_audio, struct msm_dp_audio_private, msm_dp_audio);
-
-	devm_kfree(&audio->pdev->dev, audio);
-}
diff --git a/drivers/gpu/drm/msm/dp/dp_audio.h b/drivers/gpu/drm/msm/dp/dp_audio.h
index ce2342856adb..f4539337f62e 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.h
+++ b/drivers/gpu/drm/msm/dp/dp_audio.h
@@ -36,15 +36,6 @@ struct msm_dp_audio {
 struct msm_dp_audio *msm_dp_audio_get(struct platform_device *pdev,
 			      void __iomem *link_base);
 
-/**
- * msm_dp_audio_put()
- *
- * Cleans the msm_dp_audio instance.
- *
- * @msm_dp_audio: an instance of msm_dp_audio.
- */
-void msm_dp_audio_put(struct msm_dp_audio *msm_dp_audio);
-
 int msm_dp_audio_prepare(struct drm_bridge *bridge,
 			 struct drm_connector *connector,
 			 struct hdmi_codec_daifmt *daifmt,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index aaabb953fdad..682e7dd28189 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -547,11 +547,6 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	return rc;
 }
 
-static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
-{
-	msm_dp_audio_put(dp->audio);
-}
-
 static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 {
 	int rc = 0;
@@ -1345,37 +1340,30 @@ static int msm_dp_display_probe(struct platform_device *pdev)
 
 	rc = devm_pm_runtime_enable(&pdev->dev);
 	if (rc)
-		goto err;
+		return rc;
 
 	rc = msm_dp_display_request_irq(dp);
 	if (rc)
-		goto err;
+		return rc;
 
 	if (dp->msm_dp_display.is_edp) {
 		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
 		if (rc) {
 			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
-			goto err;
+			return rc;
 		}
 	} else {
 		rc = msm_dp_display_probe_tail(&pdev->dev);
 		if (rc)
-			goto err;
+			return rc;
 	}
 
 	return rc;
-
-err:
-	msm_dp_display_deinit_sub_modules(dp);
-	return rc;
 }
 
 static void msm_dp_display_remove(struct platform_device *pdev)
 {
-	struct msm_dp_display_private *dp = dev_get_dp_display_private(&pdev->dev);
-
 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
-	msm_dp_display_deinit_sub_modules(dp);
 }
 
 static int msm_dp_pm_runtime_suspend(struct device *dev)

-- 
2.43.0
