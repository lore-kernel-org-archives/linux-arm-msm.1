Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504803;
	b=mffhiNL02zcDCvkqlKk+Sj2cUU62iA5DVz+BSYWGMyORwJx1pECy7MP3FpPaaVRCLRyc
	 jvkY3mssbxprBfLrJn148y63TrokL43zO/DbYqdMuvJf0kfh+fu/8JUzE7TsPoW56FMSZ
	 +jXeQGcs7lDoQhKO0rkRXg5tkXYOW8TLvBCqQVCXa/XUl0MEZkdIb5jIRmLDoJtJQxtFR
	 XpXq5Maan/Zs/uUNsvCp2YMnQ1DRkrBIpdBg+nJdc1uw9QQqxFf9Zrx1ic98Euf3lK/O1
	 w6Sr8HFtBP81feZCrHxcfKg828lUROZyHpHxkfcrQYZ2USjDFwNS88WTYkWefCdozOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=;
	b=uLT+PDtr6Hzq0JZRDTfJOTx0So0AL1gUoOG8AcK6RLDVyKCtRP3KAHu4eTM+urA5kv0m
	 MEKQgPg1Ub6XQVJEAJ1gP8t5Fd0UIUHuteKN37hHPy9NLTrsHrkbXizGYBIDWL7U3lTCu
	 FvBK1na4X2JIwASUfDUgg2G7eHxPzTISx6jcr3A1mIqMi2KJiKgxPK8toPpsxzLQS7Fzl
	 ZYIxhyOmAaZCXaWeHKTERxhBW1rZEgY84zoqswaXEun4q/XpAJ+F3ZX1MXePZSFuLb7Jg
	 dz+bx648edzTp4O8p27POEhfu4Q81J16kqSNLMkL90Y3Z5Sj74xtEL3hVjDdF3BbRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmzXgeu2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfWcIZNC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FED606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FED606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmzXgeu2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfWcIZNC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAp6ME942229
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=; b=dmzXgeu2ybZXw2/4
	r/M/zAFl15Fsva/lmQjw+D18p03TX0nfuQN59wJhyCmxwdQoAlOEumw5JseZBT4t
	KNP+n4zR53biuCCGQZvoifcQvpcmz/TMzDTAha3PhPOX8BILobSHlHOL6Y/QxzPJ
	hM544rWCIAbEhOco73iLObsZOkAyyjFu5eT5VoMlhm9XOiO0W7U5ssSXFs7FbG6Q
	qp5c+dn5ZhUWVdtmEA8AVOUu/Y2qS6QjKh5s6zYvvXK1luCmNoa14vq2JI+KMEsx
	m3wBjkrP3RRKN5aulvFUlg8iBooftcyPVKb0DbFQG2TyVmvbKyDiWO6gDGjGOwEe
	4I3NHA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn37xe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so74028485a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504801; x=1798109601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=;
        b=hfWcIZNCN+d0HJOfoSoyJ/3Ha0tlfZJsJchKYmRvZtqphEnNWf3N8VOnV0P9cLmM2c
         JwmfGB9X6XTjDh9lFQOu8VXH7D38VkUniuXxqvJeUjtaFBDR5eDJJJpbTcY2GdVXZ7IC
         NCf/lkzBKlt1PLte5etotuW/BFErP/NveGzewC1rEdI1Ynr/NdE7zQGD1ICucSXecS/M
         URjbrl7b1mUF++5avaMZnBnJiGh2zZ+yZGu/vr1Q0CHspB1iIlYoHAUNKWqiYPd3iWDS
         eNLdpdoyuQevobj/YOF/H4OAMuDbiv+IyW8YxXa+uRa+7JrJ7/rxblHEvExy7PaAxNZW
         NBlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504801; x=1798109601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RwsBcjR7MJrK80+YJo5DpbMnkGZEcviLYko/tSxN0gw=;
        b=aztpTugEl6WgbWbxOqC++bpJqnMLBJoeervF1XSswlCRY6tCabVjk1QT4zkuKTBXOq
         OaMtZnuWSpjv2z17yd0qNscHV6q9RW9/A33T9QQqX6UjrirREdP2/kJtYaq9s4eL8OO/
         iycXtvKcUjkWScCZuE4ft9hKsRRK/6b1F4TkLmU8Pi2Nb9uCkriMuHtrja5btLT0shk0
         4LcBGdP5lLbu5Y4bPi1CWZe72oyWuopi1AOm4IV0yMooyy9adaD0EvUKNIT2MX/JItF4
         TFptDDzhZFk/svzkt+EhfeFfwF8BgF4evYhespdoAteciVCfI81JNcNQFxNyklQlJX4c
         XCMw==
X-Forwarded-Encrypted: i=1; AL+hErH6qNrXrUNyd+Ycnxj6J0g4Fg1Lk3Z+6IC9EIAa1Z4gobrVlFKyYIR2SY9Aj13+qmjDK2coKXlNn6VB3Lbi@vger.kernel.org
X-Gm-Message-State: AB4q+uGnalAQ6CkoZsOTSkAuQJUyY2PzV3s4Mx4iwYFhHerZEs6y9TSo
	O7z+Gc6MJXcz0qVenvijAjLEj/ekMo5W5NM9VARVMEtpA+r4vBm3+xxfccQa4jGZfVWZMtza4EF
	yi+qA7JYiFUGfEjl7YXu++eazsKp+kj3V2PZPDf5vFZqYthybn4733IwUZqCmjN2kG4GQ
X-Gm-Gg: AZFdTZct6DSM2VHH8vyc6YNAeWWITEyTd1N+yh/Sy4KAtvgX/Hmv3DK0hXT0VVsmMUX
	WuCPOyzCv0klF2zxR7/rTkgMsjv37fmC+KRo/lu2iBVEpupDN7lgFM1p9FbnOYgaAJ1Qp91rvVo
	G7TskXLILG0Z7CIdMk8MZhE1j1hVBQnWf8yOwM6OqYajIuzHRaHQO8lhxKUTenJUIuZ4TQ0p+nS
	7yhlEhmjnyvos9E99jBR2Z3qw6QjjHObnUx08ho2Yxo4spaRPQ3aa5ur5OQUAveMq2CbV7QTZNX
	cysOF0rgxUEBM54C1T15hapPBqtYhLX9mjV/0Cb8H9PuCVNPp6u4Ix+I/uRweWGA8uia1xciECb
	04ExsRznq4CsakPfQfhDKGSmf0LvOYqDqo0HbogRRWSO1/M9Cic0fcPQxF5zr7XfvTsWbV0B65j
	+RA5glUYfbM4WxtpoKSO3fapEuGc9vKqhI6B7H4k5KL+eMQCOQsZCEJDJgwuZRVM6mCD5DmEB5C
	dbazJ7tKr0LEg==
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr217419285a.29.1797504800796;
        Thu, 17 Dec 2026 02:53:20 -0800 (PST)
X-Received: by 2002:a05:620a:298d:b0:94a:a844:53dc with SMTP id af79cd13be357-94f11149ce6mr217416785a.29.1797504800158;
        Thu, 17 Dec 2026 02:53:20 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11236636f8f.43.2026.12.17.02.53.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:53:17 +0100
Subject: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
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
Message-Id: <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
In-Reply-To: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: UMKZRWylVJLEcjfQ1ZES60WE5kiedJNK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX6k+PzNQDwTCj
 usHFMjXsqenC8ZXpOPMgL4c8jqmo3/ZBTzXaxg8lnhX/9/QYoYdtd/37MNJnmGsxIYc+QTZccSe
 mzjmFJLUdHua74wcWrgdZqGa+3vA/TFzWyHUVl3uB5gLq1xr4Z4zUEEAF7e1QrDIoIFEtBx/CRl
 In5/Am/3ZPB/KwmrwuJT3c0Cad/O+lovrvEUGzpGljEWdF6jI2uvagOy3y7usXy730PLKTAzlmS
 Ui7HDDOKyloFWC2QSvbIuDbvPc9bX0QKoFIjmsp3pI9JQqWtKuCAQFM82flX2tznHeA26oO/vVa
 c1ZU20qm9nHKl3lwEgBO+nr09WnZf0NeIuTE+UTaMO+Pm5ZSY0WYP8SvhyCCTvJ3mqXUGKC7iQL
 QIUD4pe415SsQzp1148q7rEQnjbF3hLeqL4h0kN9NJJPe7J4nrPlPSy/GYWubr/oWMFxi0pDCDa
 0KvjpmOvAESsXXjHPTg==
X-Proofpoint-GUID: UMKZRWylVJLEcjfQ1ZES60WE5kiedJNK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXwHfHYyWCnGTc
 9CVoQ7i06xfpRfys3NsNlctANIWKWbH2VzTwu4JoTOJW/VP7acyiReK/VdqVyMuMQ/gNzBtNlXg
 iUuXKU4Gxrzi3wF+v8sJjm6KKDVZowA=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23bf22 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=gZ4aIBoJpEVIEF-KsNAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

The TPG subdevice does not set an entity function, so it is reported as
MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
information test.

Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
index 518bc800fd4a..33524e7ab59d 100644
--- a/drivers/media/platform/qcom/camss/camss-tpg.c
+++ b/drivers/media/platform/qcom/camss/camss-tpg.c
@@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
 
 	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
 
+	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
 	sd->entity.ops = &tpg_media_ops;
 	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
 	if (ret < 0) {

-- 
2.53.0

