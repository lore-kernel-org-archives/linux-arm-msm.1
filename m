Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157513;
	b=4c4k5U9I4WrdVGsthtNeIEpR+4jqSY+NYBX+xNRgUVTqPTLrgdP2G1D+uPp2L+gWThPr
	 CI44QfiDRsFZ9Whe3aG+fsqwUVwfc0lSbvLptcAlMHT/tt2QbEJ+qp9Cd3Hmi/EzqKVor
	 7I7KkSVlIMMEv1rn4lI6PLTufhlKnBlU62IEKaVSng7JuRdFgbEb2WkpKqdKlcGXZ+dMO
	 k7xSDe/z/Yt7M7LQzJwK2GvsMsog10R9b0MqGJq1GEgXOFbWK1JoCpfqKu21RQqgrXNFz
	 //So9HddV4OOcM94W9o20X8xobFfdUBgSHyUyUUhkmeQsP8E8OWDjsmaiK3W1zWgFxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=;
	b=p+PypFNh8Wk1b+cVw4Rl2M2RTW9U81FlkAIzwW0ljZeFxRKzr7ZN3tBwaxasS4YEfT+/
	 Ivl5zj63wRUp9nZD+E/+dvNXAOjCc/OKDqT+qLzkp6dU/4occ+PCw1ghn3UBtHC88l+NK
	 IGRxuzAWZKXTTkcJDNSCCmVuiL3DGrtFdNOEngUAk29eLktKeWWfRldpKvfGNkzl/yhOn
	 R8Jm2/CjOt8YTUm5P5NuAUvY8Cn9HnQDWDfTir1dFS2fExboM/PVZwalwi+TNod7Nyzjn
	 vfdv+ndnzZGhm6zcz9YwXwYJtgD4eC8UmWaJbLPd0W5V+rCK+EZ4nL2NHy88rjGnlCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cngAhkgN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrL9UZLp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95CB606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95CB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cngAhkgN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrL9UZLp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOM37ag1828070
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=; b=cngAhkgNemnWzp8J
	5niJXRQvh+veHJuNBjBSlTkMxhff8Jr0+zXwZw7840JZixfpdQHTRHp7zSHlJF6f
	KwagI95mqwto8UG9Q8mg6bUtgktLz7tcPE6VFhVVvu20WIPc+v/ZBCSjXip6u2dI
	fLViCaA2jdsXrsAhkvPW3VWKq8wQbx7p1EfjlC8V3wToaFs4TbmfcH31US2VM1Aj
	/Oj0yoStryCzgI3bFE7kKi+cF0c9WyiQ5ANEGFCOL8rp1IqB2q7gZtX0MksTnnb2
	8QOyBSocP2/aCizOOsfEEwOLrBxSCcfvA9+hwZsXh8wnqY0SI8f0uAmYMHNwQNPH
	M+OiWg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug85jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9525571f5ccso784338885a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798157511; x=1798762311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=;
        b=jrL9UZLpMjTHfsJIJvOQKeLbuXyGViZ2Gppdg/LoUlKfqzZpLdDtG51EwYKK5d0S5r
         KBH+kfCVx/3JxcjbFODmpYz5p3KkecEZsfCaOI6cCWIQRJL8+FaE9kV9BE06ly0V4iwo
         DWnTB+jtMVshuXDQTlsp1HdB2U56B+9SKYHMzkhdTS9nCcOCjN23RY6aZxHujx1BxFvr
         OC5AxF7l19FZci0+O7EERXE9a7InQbamYLAvo+JSnt+d9w3BFiI4d/jj3iW6tj6lBqQV
         CSi0Yw1rV5JTiP4aiB1lmwZA3RONCZorOm4nKLvJ8+Fc/Gw+groODbdNaMhEst4Sao4J
         egMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157511; x=1798762311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3FN2Xgt45P4CU+bLcT07wKIx0CxR/pBkEa6Obn4fhk=;
        b=jeVNJEWSedmmSYddep+y1UotdI+VgTV93r5NqvHmxPn9tkeGR1o+WttMITBkV8YuDl
         rMz6izNVsvd4cFQh9GwR7CbiH3clTQmV1YBzoRtS+AKneF3wO2nvvoUG17ssoKnqgUlL
         uK1nV/1iRjg/W356THGISCTAPWfHWlUIn2TjZwlomnSMHQWjVYfbAWSGrRSRz108MQsN
         NbhDCzYUtc90IycDf5R2DbrDqlhCnLnYTOYriEVDxTk3Yfrob/4Kr+obJ3ohP+3A/m0t
         itH79SrBxsRKQiKH/zlKKfaczeCm66A9ilC1bDSukKCDywjstkCAXThjSstZ/rVQGaeg
         Bv1A==
X-Gm-Message-State: AB4q+uHap+MHZ6E0HKZIHThUJ+gXjIJKWJjVLXtQBUVtXD/S9LBj+k1e
	SJgNGti2h0mKdFGHgiap1SxILsalfAXNd8HMXWj0fDpflrApdEJkYzrptc0tdSMVfSKmkqz2HaM
	aJocm/oELlTVAP0dPDkHE7inC17z5Fx0FCpIfDgnb18+UShPWX0rPhggZ9b0eOjeroXvDFmcBjE
	wQ
X-Gm-Gg: AZFdTZeCejty5ilTcoTTNvxBUd7IIb79BpNmmihTnwuw7upMURjdXF1DIa06wTYo1RL
	srWdKuR+EDFaWqsiRPoGe0ty9bTsUxd2hyI0+Wg/7NEAaEE5Tur461QO54MV25oELnJdmzCksJr
	YpqRS+c9lZHqzrIdosmqhCf38dFx6jnMtijZ9ZsAFMOlxXy3DkQjvwC8KUrLc+XOxBJT7UnWUsE
	Ao+xhK8kBWu1zJcS1XcPEnYBNabkYxyLu4+9Xxh/NMuouulOGfhEXf+HcWC5M1eVUyBUi7Dm3bH
	zFXh2OV4Pl500FiyU5DEgg2qPxqD0O0G0qlMKlKLtme3FZeGJ5yBwfX6Apks5YIZOsEaTeuWGPB
	sHFymGRNfxJ/9EsT6uF9uY/c2gxh9AmUXjc4Ltsrthya0sQqevGX+Ax4WuzLrCW27grEQ/7aJu1
	cnIpR0r+Q9oIoNC5pfVTa3RG42dKBVplYfrkVLhh1z31GN3VRX3c1Lzlj3ahe3GFnTg651wueh
X-Received: by 2002:a05:620a:4593:b0:93b:fde4:4923 with SMTP id af79cd13be357-9562ba34428mr1889045585a.63.1798157510868;
        Thu, 24 Dec 2026 16:11:50 -0800 (PST)
X-Received: by 2002:a05:620a:4593:b0:93b:fde4:4923 with SMTP id af79cd13be357-9562ba34428mr1889042585a.63.1798157510432;
        Thu, 24 Dec 2026 16:11:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bfc3b6cfaasm31691671fa.3.2026.12.24.16.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:11:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 02:11:40 +0200
Subject: [PATCH 1/2] regulator: qcom_spmi: program the SAW from the calling
 CPU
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
Message-Id: <20261225-spmi-saw-speedup-v1-1-8941a399a12c@oss.qualcomm.com>
References: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
In-Reply-To: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3914;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DrYt6U+8bZ6JWVKHczRNVmhDkjUnw3BB3Nxl4LToBcg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLbTA7ogw70o7mhXxXueaP+Q/moSdp8JYTDW1J
 4D7ZC9ZJk+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay20wAAKCRCLPIo+Aiko
 1XdZB/9x+1hG0erv79FZtXgyUOGgKvcpMFCi36rkTswBuSgeMRcZoJWI9TUjQIH+JGrYAkN7+H1
 HisRY/OsxT0QUni7AOXRj2DoYpw+lDshyM3exl9Q/+8NaNDiKijKs4pmUoTWc7DibSTa/O/cGzU
 0wW1aL1eJ8VnCMxC/XVB+N1jVrr8uhbNC4EPbdYA31T2sJJ6AnknoP32LDC1H02IhdR9HRCyk8P
 BYagpf1yFr9Wn04yQ8h6xiEiqJIUs71sS+XhtZQLLJUIewKQxmBPUzXUGYkciALRihp6l7DJo6o
 iIInXB7TUYGEQqq+7d9pWtT7dqToXyqnL754rNMp5x6duZzU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: PEoULfH0U5mL1MNlb7ikUxq4aMXdfJlW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX4i0APFRsowNs
 EAELfVIyTSNRYQt/qxIOhUIpCrcQGpqB4Zt2lewMZSCV4QZtEvwvtD3ABrfl5SxCBc1IdvQtK1d
 5ZvPiQHLfyzyd0lx+PMWTjhyuANcQ6PyLjBgPz6wt2+mZFgNCg1RGC0a2UR7r/YWQPFjdWxQHBS
 png7VRUiVM8NIW5IcPAOqDYQN9fm4EDwsJJx1Cc2I3ShlQVjTsR9OyZwfkyMHIHjE6OuNcUoeEK
 jDMkcm2TYxabJz7PMcuLs7LXuhTiwOHcRUOuTnKNyMIUFue2CLknY6OsBDo6W1OxAwyk5BwjlcY
 X/ZI3ncaVCtmGoaND41yoMbHA4Eone0tRRJIS9NfiMHnuY5EUITKpKqeqpwMnQf+ucxwcotP+jZ
 WVouLMO2jk7mYx7RDjV7zx4rAsUUTWGnzde2hUsamckdHE16WnUHqIGGoHEc1hT5s+1ZNnNqgk9
 a7tw/bJzHknvuJBb9Fg==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2db4c7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=kGGaT0pIh8eVD1BRzGgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX+cbZXBA6lTkZ
 Mov9EBolkY2rPEfhV9ZfJi8KVrMz5EP2HSi+Ql1BCnOG8p+slQ9ii7lG7l9N2f0hXdSi8yzyJHB
 QkhNeGkX2zzT7JzalGh+p5rIE3e+GH8=
X-Proofpoint-ORIG-GUID: PEoULfH0U5mL1MNlb7ikUxq4aMXdfJlW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250000

Every voltage change of a SAW controlled regulator interrupts CPU0, which
is often idle, to do the SAW register writes. On MSM8996 that IPI costs
about 110 us of the ~180 us the SAW part of a VDD_APCC change takes, most
of it CPU0 leaving idle, for no reason: the SAW controls the rail shared
by all the CPUs and any of them can program it, which is what the vendor
kernel does (its cpu-vctl-list covers all the CPUs).

Write the SAW from the calling CPU instead, with interrupts disabled like
in the IPI handler: with interrupts enabled the register sequence and the
PMIC_STS poll get stretched to about 150 us. With this a VDD_APCC change
spends about 105 us in the SAW part on db820c.

The PMIC_STS poll measures its 100 us timeout in jiffies, which do not
advance while the CPU keeping them has its interrupts disabled; on that
CPU a PMIC that never reports the new level would hang the poll forever.
That could already happen when CPU0 kept the jiffies, and now it can
happen on any CPU. Poll with regmap_read_poll_timeout_atomic(), which
counts the time with ktime, and return the timeout to the regulator core
instead of silently reporting success, now that the function is no
longer an IPI callback.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom_spmi-regulator.c | 35 ++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
index 1bc40f3f2415..7df44388750b 100644
--- a/drivers/regulator/qcom_spmi-regulator.c
+++ b/drivers/regulator/qcom_spmi-regulator.c
@@ -1343,12 +1343,11 @@ static const struct regmap_config saw_regmap_config = {
 	.use_raw_spinlock = true,
 };
 
-static void spmi_saw_set_vdd(void *data)
+static int spmi_saw_set_vdd(u8 voltage_sel)
 {
 	u32 vctl, data3, avs_ctl, pmic_sts;
 	bool avs_enabled = false;
-	unsigned long timeout;
-	u8 voltage_sel = *(u8 *)data;
+	int ret;
 
 	regmap_read(saw_regmap, SAW3_AVS_CTL, &avs_ctl);
 	regmap_read(saw_regmap, SAW3_VCTL, &vctl);
@@ -1372,16 +1371,10 @@ static void spmi_saw_set_vdd(void *data)
 	regmap_write(saw_regmap, SAW3_VCTL, vctl);
 	regmap_write(saw_regmap, SAW3_SPM_PMIC_DATA_3, data3);
 
-	timeout = jiffies + usecs_to_jiffies(100);
-	do {
-		regmap_read(saw_regmap, SAW3_PMIC_STS, &pmic_sts);
-		pmic_sts &= SAW3_VCTL_DATA_MASK;
-		if (pmic_sts == (u32)voltage_sel)
-			break;
-
-		cpu_relax();
-
-	} while (time_before(jiffies, timeout));
+	ret = regmap_read_poll_timeout_atomic(saw_regmap, SAW3_PMIC_STS, pmic_sts,
+					      (pmic_sts & SAW3_VCTL_DATA_MASK) ==
+					      voltage_sel, 0, 100);
+	pmic_sts &= SAW3_VCTL_DATA_MASK;
 
 	/* After successful voltage change, switch the AVS back on */
 	if (avs_enabled) {
@@ -1392,12 +1385,15 @@ static void spmi_saw_set_vdd(void *data)
 		avs_ctl |= SAW3_AVS_CTL_TGGL_MASK;
 		regmap_write(saw_regmap, SAW3_AVS_CTL, avs_ctl);
 	}
+
+	return ret;
 }
 
 static int
 spmi_regulator_saw_set_voltage(struct regulator_dev *rdev, unsigned selector)
 {
 	struct spmi_regulator *vreg = rdev_get_drvdata(rdev);
+	unsigned long flags;
 	int ret;
 	u8 range_sel, voltage_sel;
 
@@ -1411,9 +1407,16 @@ spmi_regulator_saw_set_voltage(struct regulator_dev *rdev, unsigned selector)
 		return -EINVAL;
 	}
 
-	/* Always do the SAW register writes on the first CPU */
-	return smp_call_function_single(0, spmi_saw_set_vdd, \
-					&voltage_sel, true);
+	/*
+	 * The SAW controls the rail of all the CPUs and any of them may
+	 * program it. Keep interrupts off so that nothing stretches the
+	 * sequence while the PMIC is waiting for it.
+	 */
+	local_irq_save(flags);
+	ret = spmi_saw_set_vdd(voltage_sel);
+	local_irq_restore(flags);
+
+	return ret;
 }
 
 static struct regulator_ops spmi_saw_ops = {};

-- 
2.47.3

