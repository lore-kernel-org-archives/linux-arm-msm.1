Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185338;
	b=dceUEz+a7SRo85pVYVRG2FnbUFINIKqVUhwDKMp2Rz4JwBNwnMbS4hmzCRabB3jQpUpV
	 /eHZeayvVMUlHV+A1+ad+GATCZgF+rCvhvrYelYrcobjzwKBBA5h7wgNqPR7ogXjHYqmF
	 KePnaSIdJLBMog69yeTZthBfznkLHEm571NlY1CjAgzuz5YCrTc8SaTjMHfExM9H2mSDb
	 sOcjerQF1jD+hlGcC6CjkhmL1d7INbyaS7wVgdz/zY8RU58cY4EUOAtte+JJbS+4IXVtl
	 YjoG7jEUfZ5d6Un3mNDb7wEtiCcapD+irzgjcshbX91LJjxVn1H8lRFQANg0ZjfNsTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
	b=JUKu21r8mjX25xyCxFoY9hk2sutqA5GjSgv16sdClQgtQGj2Es+vUuK0HksVcLZOWndt
	 z5JvgKzSwwGYOkN4qtAzbjZj5RvNrDhOogsS3bD4k05hPp4dM0KpebHBQjwCIAQBBS6fz
	 bvUpX8m4GPgkS6IEZ2il+4A8lxPXFHyqXyBSiHNNb+L+qg1SIEs32SNUW2H//febBl2+f
	 mGLvue9InUPOi8zjoM0hh5UPN3I30Cw/4d9ro5xwx1xSfNebkChwpGWOL9r8MuOyHTFki
	 BDEoydvRge/csurd6ItDvZidkVK4uzjtvDsyDlpqglx1PB1an01RVLSDFq+d2jDAZ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947C8606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947C8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FOmOAeJn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ckj6GSBo
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP6IYgH500711
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=; b=FOmOAeJnd3aB+Lsp
	gIErgkwm09xhguLFUwbuvotGSXZZsE8pmzV2wkh10BhPqDelmAdjVReYckxG+dkf
	5NXIuawt86qy2aU4h5OSzlIwRvXA680itlTNh1CkZJ8r5O0fhV4sggXnMG8q9zTE
	xBaxxDYSgsvfgO3pDYDhJE0917fuP9ZuU4UoHlRVhQJ0VL082uxsF804OvWGxVC9
	0NK7NldxoefTvJwNYJnBqGltJGvl9On7oeS5hJl+8mnAwvRwiJgaOBqXepUt+Fv1
	djGWlQn4jaPImffmjaOPNJlQOsR0jNbzVPyJmcnQFkzoJXT9URBJKyAodTOaBnpy
	UAlZ5g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wg6kc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 07:55:36 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f5190fso1445630c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185336; x=1798790136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=Ckj6GSBoP3lC0a7qy0zHXGPW3cMIlqosl8Zfmr8ky9my3+TYLoioSWFFOmyFQJwNSj
         zcJdA8tL36HEAbIU1xqE2XKVMjuB+Me3Bi2qNxY2Ypzmenvd2YUcuBGr4xRX8GmocxCm
         OkBGS8T4vnWXI7/pwyZ2amw/oD8KgM+WgGEk+ND/aV9uEJMTo4nkZL+3HWnGRZLS3CKC
         veEfGurvnZnmog1AIltNB9VXi1uXvQhHLgIeW12Mi/6siAkZhAYQfAUz6L3gGYnit9r3
         sgoBzU0oZUfNvnLgUMrEKfp2Whb0bGJKCmVXXQJFyQ2FfxZ3nyhQ1PH88cm8QCZ5ixbf
         OI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185336; x=1798790136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KllCt5l4mgLY3CRmTWEOxO2jBtH7/gCFoKGdomhKZ88=;
        b=sUOZG0JDfK9B0Z+8S3Ubx3yV+umAXA3dwLQYxPem9rCZrlt7vcBQgWI2JXhYjXvM3N
         qiYEYto7gIDobQ6Tt9ZECMO5GiJW87L3hE75QOOF/PvBHRCqpu2HjklZg6vOzX1KtyDT
         N+/a8BQ2XYKg07hFE2nx3VhkuRaFB3wTsma6uEX5U/t92w4w/fOgjYK3jD8nIHUDH2e1
         JDSB6mmowe6jCoXcNxVE2M6KZ20oJcLVLz3v3lw6jmBPlu5AmCjs3+lY97JloM9fE6yp
         7Xzja3YMr/aso5MrK14P3v31mdcZhl9qiEZU2LS/bClO5tKoj4nSx3KzcZaD/Z20et0P
         hOtw==
X-Gm-Message-State: AB4q+uEepZhCuGkwXHgNLWHgH8vexCumQy1SMSHOs5oimozAPMLJ2u8e
	0Hscn7ovydeVDWq0poFoJaWjZkx48gQg7VM5jua6kgWe1NmHYlwOyy/SgwwbH6xZiNPilBLiBf8
	bNVden4D6Jh1mp4CTwlhAQ40W/6WH8ZAAiNVImGmcfFn1JotGq3W+QxUYJWU4Rj92NhYJ
X-Gm-Gg: AZFdTZeWsg2CZ2L0awbZM3joPaWOOmQN5uuTAPhkD3KAxlrlvhIpUbAVQEHGzyJoBu9
	JnedmDXEJ3+yvZdkWXG8JatmkJIqL8ibwe639Qt+tb0/vIPaUoTGaLmGjLG33ExO0fCFtak736G
	GF6XocTvXID517JSsI1PSv/62VsIskkdU6jOU3V+TGQv70Hwj5r2Al6Ds35OpxAb3QAAuLeXqU5
	fx1aEC2gjDSdbfdBuftz5Nb7e9jwTiuP+S5X2sd4y5VmUXWuJhbqqc6kb1zIvwg7RoZK8zma0n7
	0WCYgQQICt0Z5h8iysV4koVWFmcfijno8r5IdNOmS3PMZiCmYeEwgAx8j/JO5xzk5xy6Ye3qqsI
	C5vnOvodxxg++yuEqArcv5gavXLU95yNW4VHP1QKVlm6NIw2e3f05gJRU2cvfhHZSRhfDXLejU4
	iyzQfBQ7vhHUOJA03vxGOpGVevImb/LiQUGYHq
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879159c88.28.1798185336016;
        Thu, 24 Dec 2026 23:55:36 -0800 (PST)
X-Received: by 2002:a05:701a:cc5d:20b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1c9b7bc8203mr9879136c88.28.1798185335524;
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:35 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:28 -0800
Subject: [PATCH v6 3/4] leds: rgb: leds-qcom-lpg: Stop the channels when
 clearing a pattern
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-3-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=4205;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=tutkpkWXn97qLvkM27XcTfI6bYgxDdyW9MhfH1sBolM=;
 b=XsnNkjQARqT3LK/FsXLn7Xp7G9DemiSz2JrdCJtbedUdpL7XSQ83UF/eRVhX1sf/tadymwdyg
 /2oBG/kCedeDbmu+MBFUWTzhHCe5CXvIV5Ow2fCXpMjIULpdQsyBt1M
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: ACPtmEwyhae-y2DIk1_z92pAqNw-8hU8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX25QcxQH7IusD
 c1CaYMqLqEuWr7zhJJVsf6kGxoD4qhscJ8PEUckicwEdoebQTUAiFaNRZO0zU9dMO+t58qGwucS
 /BkfQjHaGkRWnYr+nRE8uZchAPZqtHpue89vm73uRTmXH3Ekj/KSEenn2XtlPQgQcI97Ypm4i4s
 HZcfv6DQD+z3YsTHh2zmYK/VTWK5nwuODMeEe9s6OjRNWh7APLRXfmY9f7evm5i+OAdopKLNnNH
 OYLDZBFBDdYD1FS3j/HiRTS2uaywlWlnm7vkjIE8vguudVEGSeSU9GTn3Xj4UargZ7Zds9ekEb8
 V5jpX8ZHX5x17kFspT5cS2RodG7HFv5xyc5+z2U4o5ppYQFx/L4BfjuLR4ooGjch0sPYqLarjy8
 D5O0Tp9GXafq5DdmCNneej7WFxpUonaTm09PSqaiBl9gvsXn+BN8G4X4N7+4HtPBlNrPqZ7oL71
 ZxmfiS1fvAeD2uQFUVg==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e2178 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JwN4WyBOuAHebKbHXuwA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: ACPtmEwyhae-y2DIk1_z92pAqNw-8hU8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfXz9MpT/Psjh33
 tYrMpkB3GlcDFx8M2kA8F0bMdXGyFBbNCty5ZjJlBOVd0hppG5gZ73d+Jd5/SHaKwQwUOcfl5i0
 Qh+AGbXIyVwCv/kDKhR4sUflVAKVBCM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

lpg_pattern_clear() releases the LUT range of a pattern without stopping
the channels that are playing it. The pattern trigger clears the pattern
before writing a new one, so until the channels are programmed again
they can keep playing a LUT range that has just been released and may be
overwritten by another LED or by the next pattern.

Stop the channels (TRILED enable, PWM output, ramp generator and PBS
trigger) before the LUT range is released. Add lpg_pattern_stop() for
that, which tears down every channel even if one of the register accesses
fails and returns the first error, as the LUT space is released
regardless. A LED that has no pattern is not stopped, so that a LED lit
at a constant brightness isn't blanked by a clear. The brightness is left
untouched.

Fixes: 24e2d05d1b68 ("leds: Add driver for Qualcomm LPG")
Fixes: 6ab1f766a80a ("leds: rgb: leds-qcom-lpg: Add support for PPG through single SDAM")
Fixes: 5e9ff626861a ("leds: rgb: leds-qcom-lpg: Include support for PPG with dedicated LUT SDAM")
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 80 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 3 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 9cfac8c1a120..0c78697c86f0 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1172,28 +1172,102 @@ static int lpg_pattern_mc_set(struct led_classdev *cdev,
 	return 0;
 }
 
+static int lpg_channel_stop(struct lpg_channel *chan)
+{
+	struct lpg *lpg = chan->lpg;
+	int first_err = 0;
+	int ret;
+
+	/* Attempt every step even if an earlier one fails, and return the first error */
+	ret = regmap_update_bits(lpg->map, chan->base + PWM_ENABLE_CONTROL_REG,
+				 LPG_ENABLE_CONTROL_OUTPUT |
+				 LPG_ENABLE_CONTROL_RAMP_GEN, 0);
+	if (ret)
+		first_err = ret;
+
+	ret = lpg_sdam_configure_triggers(chan, 0);
+	if (ret < 0 && !first_err)
+		first_err = ret;
+
+	ret = lpg_clear_pbs_trigger(lpg, chan->lut_mask);
+	if (ret && !first_err)
+		first_err = ret;
+
+	/* The hardware state is unknown on error, force a full reprogram */
+	chan->enabled = false;
+	chan->ramp_enabled = false;
+
+	return first_err;
+}
+
+static int lpg_pattern_stop(struct lpg_led *led)
+{
+	struct lpg *lpg = led->lpg;
+	unsigned int triled_mask = 0;
+	unsigned int i;
+	int first_err;
+	int ret;
+
+	lockdep_assert_held(&lpg->lock);
+
+	/*
+	 * The callers free the LUT space even if stopping fails, so stop every
+	 * channel regardless of errors and report the first one.
+	 */
+	for (i = 0; i < led->num_channels; i++)
+		triled_mask |= led->channels[i]->triled_mask;
+	first_err = triled_set(lpg, triled_mask, 0);
+
+	for (i = 0; i < led->num_channels; i++) {
+		ret = lpg_channel_stop(led->channels[i]);
+		if (ret && !first_err)
+			first_err = ret;
+	}
+
+	return first_err;
+}
+
+static bool lpg_pattern_active(struct lpg_led *led)
+{
+	unsigned int i;
+
+	for (i = 0; i < led->num_channels; i++)
+		if (led->channels[i]->pattern_lo_idx != led->channels[i]->pattern_hi_idx)
+			return true;
+
+	return false;
+}
+
 static int lpg_pattern_clear(struct lpg_led *led)
 {
 	struct lpg_channel *chan;
 	struct lpg *lpg = led->lpg;
+	int ret = 0;
 	int i;
 
 	mutex_lock(&lpg->lock);
 
+	/*
+	 * Stop the channels before their LUT ranges are released, and release
+	 * them even if stopping fails. The brightness is left untouched. A LED
+	 * without a pattern is not stopped, as it may be lit at a constant
+	 * brightness.
+	 */
+	if (lpg_pattern_active(led))
+		ret = lpg_pattern_stop(led);
+
 	chan = led->channels[0];
 	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
 
 	for (i = 0; i < led->num_channels; i++) {
 		chan = led->channels[i];
-		lpg_sdam_configure_triggers(chan, 0);
-		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
 		chan->pattern_lo_idx = 0;
 		chan->pattern_hi_idx = 0;
 	}
 
 	mutex_unlock(&lpg->lock);
 
-	return 0;
+	return ret;
 }
 
 static int lpg_pattern_single_clear(struct led_classdev *cdev)

-- 
2.43.0

