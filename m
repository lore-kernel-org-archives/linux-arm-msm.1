Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709955;
	b=Y4mSJcOc1eS8LhtkzT/4YEca1KTEOEU6HjLtRSIQLWJLqZrGCtbeI0vjpTQiZVlCnxw0
	 B4M7kWycfxEnFAQvF6qIRtKwkPCNBFB+2lgQiZem2jQn7Qq6jnmogCKs1AcnZVk1lT9Og
	 +dpJqBphRN9gXicC3MWx+0gZ/9jfqm7rWcmUDBUOgb/Fik8o9G1nvdXSAGrI6ErSE8lkh
	 ZUp7/cENqRvyBggeKOsnUf5uCJOtCJjsxdcK0VI4Z/4/FxHUsvdVynsNgBbBk9XudA7Cl
	 9Jm+uI6r9JGxnqo/wACsqZjsGjVER6Wq3Nf5WGzzKek+uDw7YM4x760Ww+dg22wdBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=;
	b=0WUfn7RerCwUm9Or4EdARb97zjt6ItPMm6eTgEN+7gpp4ZnevAI/ocZMJnzEuA851li1
	 MJAT/RExDppIrVpehAPuIxNEJErzJQQ3Lt+gSyMUhYgzpaCOktH0YJNBkXpHnG0TknYWn
	 J9ITreetRxDCJbSOx6jS5Z80PSz0SKGqFDrSoo87cp5/+1VQZz4kohVhD9doe1qOOHikm
	 llOhCzzB22MhpXo9ZOw5xhcsfqcgGjgw9B4+bw8/LgUM8bVJfICT7GFIZnkXFZfTd4LFB
	 cdA8o/OYEFoJbaJuhq0W5/ZCv76krEhqbYvkTsI1avVSECyT8kAkiriiA441CWWi8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuqXdWBr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHHOkSJg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73294606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73294606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuqXdWBr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHHOkSJg
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WExp1764104
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=; b=kuqXdWBrOgh5DPnH
	MhuHhYwZxI1ZhHB1Jze8L7uWKLgRT6UKFNkq2uFt0ZNVllNJ/+UsB0uAv10C4byh
	QvYw7BJKN3p88OUwWnHx/yuOoMa9FXYdxzSZqgE4VYyBv77ET7QWfh4krHQYii4m
	FbrRMkJLQQFUFJjP4lClagAvlelQdWFSw5BjB1Ef7TLRRDrJQX29NJAhDWh+5M4L
	2YXu2d72Lnhv6I8OqrbAJH5smzVK6zpQTtPQoewFAPEiPf1CY5nhYEPydTUyJHBe
	S/gr/kdMpEM8uouQe+qgxCxoSJ8VdvDvOzdJL+WpQeJwODEf56el8GITRN/o1mKj
	itnpeg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh47v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:39:13 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso9572812a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709953; x=1799314753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=;
        b=NHHOkSJgR37zN/O1bbVPmy/vRnRbhtHI5gHb0FNvzAcjDvHNHj6i3Vlx5dJHw0y+Ao
         5JLTm7vA3ECPYtap/KAZQH1oKn+9/TvKyexC/7NfmjMKSBL+dxrgOOMwEj3z3iTzJ+8t
         O4fkGd7zkyzXfRgmwJ9lUhK/r/d+ZOhupPRfmF/jX9DOXeh/UnXFp+qrv3s2nkvxqSja
         cxSX9X0V8Sswf6il62H2uzHy3CHUL9Uu/NKGYrp6vm8Eos8b3r57v/CxPsVqRId6H6XK
         gcbIFYK3oQxfO5BxZ+ZxC92VXirwO9cHeoIMSC6qAs6/YhR4p2XAJYxJP6gOnbQo3uhp
         iOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709953; x=1799314753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=;
        b=cMkjesAybkSQxCtQDlyDUyG/tLYBBC3PzC+CbQEC6rWdIPA4+JEOyxk0STWk+7Pe5E
         ZTFUCBbjBGgOKJ3hkT6XHrti92JY//c80ejE8CBQOnFesfRBSFL3Ez3gdccG7/C+j9BI
         KLDfLJwTtyUbcERoZe/MkbTPPlnMq+88Shh7Nms7AG4APJ9R6Dh8o8M71G6XF1FOqUVA
         +AbGbQuZlTDpIcRbSDEmuuLrraumJDevUFm1VNkSA6/yFyYK9tGYUDtMBS5pk6Rc/GCD
         dwMwvq9cM23S+Jro7AEKpb61RlS/ne9ovBeU++V+uuc7LVCyGcudBFNT6EdP+xU8JM22
         IzLg==
X-Forwarded-Encrypted: i=1; AL+hErFfbe+tvnR2L0I1RQqsdHYCHW2vCXDEOIR3DL73DFS8qzSG4Q0ESASjX4xioo31oOZHf/NbbNcMtxxQpjdU@vger.kernel.org
X-Gm-Message-State: AB4q+uG95pU7XtvI/zCCkTPUb4Lr6x8z1U4TCZVTLhszcv2Q5Pg2dA65
	qnom6oP3rfrx4b4W/iRV+BykJUZQ7HlLA+POGifxz36TgvHQesPDceFyc6d9oEz7Bgurzk0xpOx
	kEQeZTTnYMX/XFR3Ff78QW6fCA/iE1KnKHZ8Lntt7xA5NaHKspItBEK+omsdG6HqQrXFy
X-Gm-Gg: AZFdTZcFstSTlO7kjCUORqqYNJ2YL15uKezlnfksehqUkjtsfGhfXaaIkde4e4UuqZT
	RALO15zh1OndWeJYJNWLUV+8r92M1emgcK7ANhVfXFC9GGKqa6JMsv/8tGYCq27AMmJImNPzDy4
	0ZLkszJwvtk+kmHxMWtOZgdU+lM95/CgEwvEe8n8AaUJFHDUeGNWrlvY7HlM+ewJdVDaYNEiDRj
	wstFCRl1q9ljsJBoO5GGBEPWMbX6q8LKjm8W4d0WXIHebjSoVF86fUA1aFb6O1URqc7RC5FFmh7
	cDxfgCAkf0vDckQLWMsn+B8HT/6An4cFz5P1SSAoZJ1NKDqpfq1t3rcS01mAGowEoefEw6n/1bM
	xyz9OxqKYrhpZ2MpMv67QWmjqkbLCqowvmIaPLfNOWSekLECzT0jUk/+OUzJFGw4qfKfoVIq4E2
	87j08=
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr24025346a91.3.1798709953042;
        Thu, 31 Dec 2026 01:39:13 -0800 (PST)
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr24025319a91.3.1798709952529;
        Thu, 31 Dec 2026 01:39:12 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:12 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:40 +0530
Subject: [PATCH v3 10/10] iio: adc: qcom-spmi-adc5-gen3: Add support for
 Gen4 ADC master PMICs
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
Message-Id: <20261231-pmic5_gen4_adc-v3-10-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1638;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=1w9yTAyLucdXxYhPPxgrg5/5FxEAq1YuVrA2BON1DFE=;
 b=Oa0YOE2dESGRWSb3RXi4lfwTQblQBne2A50oGmsGpbXfreEX1SZe4ylbsda0HBMwCB0jxE6DE
 IMUExgOFHRiDCDH7OZ9sxGupTWAy+wQUuXiUWgPPn7on7hjMlCxmPe7
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: _l6jqmIB_S3clWC4RoDHVv-AotBHR5EQ
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3622c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Ug6b_3haKecD3s3ke0IA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX+cAGTDgBr+qC
 TBHt6qba9LAA0+rRLxHq6+1oUsw8wpgOrPuFd70ivsdoZoeYonUWi6Kyh4g2YtWa2zyZkPN+boh
 wXJiZQcEg6k1XOmabGXznqgR6oorDAk=
X-Proofpoint-ORIG-GUID: _l6jqmIB_S3clWC4RoDHVv-AotBHR5EQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX/gbb03yqrWsD
 DQdxZpCTW9J3V8/t0ybSW7OD+zANjcFsQgD5PPtJ+tdL0aW21SQ6oxgFaztGrjKcpJjGon1LDUR
 rQfIIRiYJFkT7l7uemY+kiBLxCt5GHniFWcgAP0AnQtKir5BB0fhu8jyQhzf2gP/28jqx592WNc
 kkGLRdxr1f9vrlP/t6ugxn9iVmzCzR+PTGTN2sAH6swNCJSVY72yXixWYVeeERXZdaomZM6HN+9
 J9efdLLu6/4AWVv64v48dTXO1Iw1Ug9PPamPRLwyUO49XT0wxk9DX8jzq6qBw0zs2YSLk5GnEqg
 Sx1bT3XjQSBWooSkH3Vni6Bdz9f1q5hFaYQ1QX6lOMTZju+Qdiy7DAcQePynijmCC8oUlmz37R4
 7WBTk1vlWrxZyZL1+3rVrlMXNdq2x3fpqGXBQPErdHJgkeVBnc66kfuJo502/PTKn+WPObKCKpn
 xlMhhuJPW2fNXg1xrBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

At present, support is present for Gen4 ADC channels under a master PMIC
with Gen3 ADC, through the ADC channel property "qcom,adc5-gen4". Add a
compatible string "qcom,spmi-adc5-gen4" to support a master PMIC with Gen4
ADC.

For Gen4 master PMIC, add a new DT property "qcom,adc5-gen3" to distinguish
Gen3 channels under a Gen4 master, similar to the channel property
"qcom,adc5-gen4". A channel without either of these properties is
considered to be of the same type indicated by the top-level compatible
string.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 24937648776a..a2dcb7cdf77e 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -527,8 +527,10 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 	if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen4"))
 		data = &adc5_gen4_data_pmic;
-	else
+	else if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen3"))
 		data = &adc5_gen3_data_pmic;
+	else
+		data = adc->data;
 	prop->common_props.data = data;
 
 	if (!data->adc_chans[chan].info_mask)
@@ -597,6 +599,10 @@ static const struct of_device_id adc5_match_table[] = {
 		.compatible = "qcom,spmi-adc5-gen3",
 		.data = &adc5_gen3_data_pmic,
 	},
+	{
+		.compatible = "qcom,spmi-adc5-gen4",
+		.data = &adc5_gen4_data_pmic,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, adc5_match_table);

-- 
2.43.0

