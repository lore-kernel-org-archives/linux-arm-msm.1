Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709933;
	b=1zxCZ82i2fFqr21Obbd8C05DjdjS1oanqh1WvWV6kBIg/Jv72qzXR3N1uQjUk8DbBid5
	 vyk8camrZQRZtqwAojS0OKD5nMpDqBG6avLFc7/DliEng7HfTGi3W0uH6IrExdfO4GI6A
	 Cr1BUzh7BGrANOFx5czcTOkvJlUqhg3JBFhs0OwzkZxQPFd3P3149Knvoo7IjB6NrHgIZ
	 CVT1NdHNlmzq+p0t67GNodzZPusX6sgnXiidbuqATSx84XC51RKGYI1SbphHQcWLOaRbM
	 YQTF0AeGwRPpdoIlamzrVxa/E3hXM1C8NS3cO082oxqjc8/MqIXZ33z8UiUr4E1FA3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BZzRvHIl+ROy3Y61lLzBwMHXHRfPJrPF4JDSeJZbjQ4=;
	b=2bD40nuu94G6qPxtmai/BD+1US1SsuHagXEYT1lZkrF9MvJxOuQq3tDwaFy/vqjMyiID
	 Juhor575TJxlyN9+Ms2ru9FzJllLCsCyf8O39vKB1QBwXUu4NLsf96j58rO4TVC3knvXo
	 8Xg+/oxv+sNhVy0NIYkAArkn00cPmFnaNdWdWm3sOY+InfjMT675Spss+XyPNXq/os3kU
	 NHSaXzf3ml0ANctOHm7xM8+YOx4N8NQwpvbnEWM8OMCeGsnrvrv6KkpBBFd3E3AT42UDn
	 qwpqy8cEEM78Zx89w/R2csH+l+79C5OSnEsktsA/f2BB+AAeNhIUwVj6qZrEu4zxbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1DyknRG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2u5gbvq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABEF606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABEF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1DyknRG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2u5gbvq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9Ux6g3828199
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BZzRvHIl+ROy3Y61lLzBwMHXHRfPJrPF4JDSeJZbjQ4=; b=e1DyknRG+57kqO9c
	jYaCf+jmOvLkck6vducaxb+P47W06GCTQ9Jvm8154k92yPMBcZNuYQX5OEKGRJYx
	Vz8UHzl5lRrUhbEOzolzhMaGzyABk6vYgQ2J9pBHhmnIAVtdYLFr/xhT/7V20TX2
	1JHq/wXh/WaS+fciOnbmuvOqePDRCkbb4no6z0IEA9O0/hCWiz06R/WPMwkJ+IdB
	grpAl4bkGGQcvYAXBUldNzb4/rhq0iydAJw28pp19U6OnzLqABpduGMFjrY1NSdC
	HJKrhRq31y2+K1md7HzwmLJSP6HZULg+deBY0EBmto2u0T39zasP+0MHaihx88b8
	46UAIw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40x2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc3799ae1bso4232306a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709932; x=1799314732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZzRvHIl+ROy3Y61lLzBwMHXHRfPJrPF4JDSeJZbjQ4=;
        b=B2u5gbvqZPEEyYyUgIIa58tSjeKtCJ8zYLwXat7A7zeVpZHFaxU+ITrtzANs0Xn5LS
         L3vOqnO9GUdp82GgkEqNjc0MSFgiz8UtD0hwdStDNuXUfCY449S9WAKBjE4pfI0ByP/u
         LJLSFHtcjlepeHHknIlMTMHFuroC5qq4PfHIMbCfPVtlJiOAfPrlhWyCK08Tpg/Lf+aZ
         EkjKpU21ZSNFIfAOCbm4aFonhiXEhECH56Sbe/dyejZVmzlq61dCy4JIvBWJY3jdr1Ts
         3N1udLWfnR90N4WXiakj/lhQXTLEvoZ47+LTlrdvEcw9iM44tTlD0ollHKuflZ0i7xaN
         lxNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709932; x=1799314732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BZzRvHIl+ROy3Y61lLzBwMHXHRfPJrPF4JDSeJZbjQ4=;
        b=OD0kByK8882nmYz3xTZ4CSTzdvOrYt8zYlWKDEkVDmew8Shxrdh2YP98OybY6R/t9/
         kw9B6PgO5lMSxDXkKKNEVEvDHHw5AXVlOeE3amfPbrnQ1cvDM6gVvHUsQNeAb6NjMgMN
         DgmuXodSk0Bc7qAbirReAKWjurFpBfcYlgVTKcmDkQWuyMKvphcX5IAlDeYpezUoY0UH
         o85SxzCFFe9l2k6G0BjBQ9feqc3MSxgtJNO5qXivtZPpNraZTr1JDcH+KJ6fNUqCZweU
         Kl21NqNN8VxFlCx6H+hG6x8umZeFXrlAXrFa06rVhvuyOIjesdlqbACIs7aMrNhyfK/D
         q79g==
X-Forwarded-Encrypted: i=1; AL+hErEOAFKZOMt1zO1hsU/bvGTT2Gyg3DAJCILl5x70WJCgGhxcb4gaJkuuIy3HSVtSexTTKuNSfc/JJY80DStK@vger.kernel.org
X-Gm-Message-State: AB4q+uEVQoKZePHxjFhelDO0ecn1CnzLvSiw5XDnvjr1KLHm19z/OCJi
	HZlhSapSTnJljFlLjlhOnwP2YxHWLxqfPB4r/rM6WbSrjaRNjO+d0OAxVbIexhHgsZ1gIul4vGH
	lCq3l+WiFBNKWZSrXMc1OzjvuY4jIhVdl4k98FbOy5ixM1TPeMdcMsYtZz6uWl2ww/vaD
X-Gm-Gg: AZFdTZevMBXtvP//wyKD0tPEVG9wideJcndLbkwD7ZupI3GFE7wdaFH+L3WApPYfo48
	pu7x/Cts7TbOz8ESLZWvxm6anUpjMvzjWw4zhBtTfkHDBlxTCC3suBNiiM4r3AmLORbNYRLLnIl
	6TL9w2iuCWH2KbmxSu+2zcVbpWknAsmXefQk6IPfLy6SthuLIkFsZlOPA00ywqQpliLF0WXdu29
	l7eRXh+VMyWq8d9iQNV81rwZWwIrpVJodvOugLmr3fIKznMtidpLxdTz7ehDAeW7vVB94M9kycV
	GQkJX55T0rkk0EjRYvyOBNbZ5vjWvTUqPLSkRmarEjfAiYBxWTChUJkMcoiBha3HqRNo6lkJ60W
	A4tO5rZVOtlwsC6HchW5vM8GAbfKU0GiZlTcfn12TRnnbLjwfyF6UgXddri7DPh+E13WWthkqTm
	Wy7Qw=
X-Received: by 2002:a17:90b:390a:b0:3bb:9913:8d8c with SMTP id 98e67ed59e1d1-3bbbb6b90d8mr25097040a91.55.1798709931987;
        Thu, 31 Dec 2026 01:38:51 -0800 (PST)
X-Received: by 2002:a17:90b:390a:b0:3bb:9913:8d8c with SMTP id 98e67ed59e1d1-3bbbb6b90d8mr25097006a91.55.1798709931470;
        Thu, 31 Dec 2026 01:38:51 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:51 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:37 +0530
Subject: [PATCH v3 07/10] thermal: qcom: qcom-spmi-adc-tm5-gen3: Add
 support for QCOM PMIC5 Gen4 ADC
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
Message-Id: <20261231-pmic5_gen4_adc-v3-7-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=3692;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=dyNhj3XRnVgHmmBKg+HfOSMESRK5yWf7nCtTk2ON2Zg=;
 b=bj/AzlXLs+XMQajFjgJEsER/EIJ9Rgdyu/rTvfv2mJZP6kkOSDc2e0CkGb6CRfdEIzefxSYac
 7jxxgGIKPwnD0mkxMsv9A4LUtTpCnCl9+x15NdLbFsECBBkkj46Cr6x
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX8gEvyZB55od6
 pnxztZ8X0IQOBw3lckPgBaQylJ7M4ztfUlyRN4qJIqFcLluBCQD8SQ8MG5geqhK+7HjO+KQ2iOk
 6VNr/v1hm5XYSS2n7Rj1uI6fW5m7LzA=
X-Proofpoint-GUID: wY5r0VjD9bihlWlT7SDbtk8GYDG1IF4I
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3622ac cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=SDWTsNWzdYv6hb3AsToA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX46NDdZwhP2DY
 3XpUsNt7JsGa3oxXXAolspUdWUhhJ9tLpDPQqJhuTAZO8WisAu8u936ZbWJJo0Iz7EnYYXah9dP
 t71MjuSLpfi6QDxDs2UTfGj43WMY0TJ8knompiNOR0c+B/8gR10iYiRWDk0QYEWhvNBJWJ4eAqJ
 YnOgqKO54Zqrqsr/X6DQ+h9kkNBGmRdG+lEQZpIvsdssSdPS4rUn3eIBm4zQghc+gD7Ed9uYz0m
 6rdG9YTZxem3mjO21FdSggJlX572q5w4VdeOf51qvJvjOFc8s+tW97HgNnuuDvyCl2485RS2A4e
 B1I5+8e6NejYNjWL4Kxs66RN5UG0s5J9EYerhvVxVjg1+nDqYM6VQezDy7sbpzFPUBFqflWA4w0
 y0Hea826lpO86QPQFENJ4iXu+lE2sy9eunaYDFT//6t2wrjfZ19Jqwy3QrCgzxcSw0lQtTkrNMs
 PSlNsEPXoNap+Q2vi0g==
X-Proofpoint-ORIG-GUID: wY5r0VjD9bihlWlT7SDbtk8GYDG1IF4I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made
for improved performance, mostly at the hardware level.

One significant software change is that ratiometric conversion resolution
has been increased from 14 bits to 16 bits. Use the full_scale_code_raw
parameter inherited from the main ADC driver to distinguish between Gen3
and Gen4 ADC thermistor channels for this.

In the latest PMIC arbiter version (v8), there can be up to 4 buses
under the PMIC arbiter and 32 PMICs under each bus. In order to
support communication between ADC on the master PMIC and ADCs on any
of the other PMICs, a field of width 2 bits is added for bus index
and the bits for SID are extended from 4 to 5 bits, in the SID
register. Add support for this.

Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
index 6ff116541ff3..48215f257de7 100644
--- a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
+++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
@@ -211,9 +211,10 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
 				  int low_temp, int high_temp)
 {
 	struct adc_tm5_gen3_chip *adc_tm5 = prop->chip;
+	const u32 scal_code = prop->common_props.data->full_scale_code_raw;
 	u8 buf[ADC_TM5_GEN3_CONFIG_REGS];
-	u8 conv_req;
 	u16 adc_code;
+	u8 conv_req;
 	int ret;
 
 	ret = adc5_gen3_poll_wait_hs(adc_tm5->dev_data, prop->sdam_index);
@@ -225,8 +226,9 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
 	if (ret < 0)
 		return ret;
 
-	/* Write SID */
-	buf[0] = FIELD_PREP(ADC5_GEN3_SID_MASK, prop->common_props.sid);
+	/* Write SID and bus_id */
+	buf[0] = FIELD_PREP(ADC5_GEN4_BUS_INDEX_MASK, prop->common_props.bus_index) |
+		 FIELD_PREP(ADC5_GEN4_SID_MASK, prop->common_props.sid);
 
 	/* Select TM channel and indicate there is an actual conversion request */
 	buf[1] = ADC5_GEN3_CHAN_CONV_REQ | prop->tm_chan_index;
@@ -252,7 +254,7 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
 	/* High temperature corresponds to low voltage threshold */
 	prop->low_thr_en = (high_temp != INT_MAX);
 	if (prop->low_thr_en) {
-		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high_temp, RATIO_MAX_ADC7);
+		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high_temp, scal_code);
 		put_unaligned_le16(adc_code, &buf[8]);
 		buf[7] |= ADC5_GEN3_LOW_THR_INT_EN;
 	}
@@ -260,7 +262,7 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
 	/* Low temperature corresponds to high voltage threshold */
 	prop->high_thr_en = (low_temp != -INT_MAX);
 	if (prop->high_thr_en) {
-		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low_temp, RATIO_MAX_ADC7);
+		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low_temp, scal_code);
 		put_unaligned_le16(adc_code, &buf[10]);
 		buf[7] |= ADC5_GEN3_HIGH_THR_INT_EN;
 	}
@@ -306,7 +308,7 @@ static int adc_tm5_register_tzd(struct adc_tm5_gen3_chip *adc_tm5)
 	int ret;
 
 	for (int i = 0; i < adc_tm5->nchannels; i++) {
-		channel = ADC5_GEN3_V_CHAN(adc_tm5->chan_props[i].common_props);
+		channel = ADC5_GEN4_V_CHAN(adc_tm5->chan_props[i].common_props);
 		tzd = devm_thermal_of_zone_register(adc_tm5->dev, channel,
 						    &adc_tm5->chan_props[i],
 						    &adc_tm_ops);

-- 
2.43.0

