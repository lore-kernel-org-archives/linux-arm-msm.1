Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642820;
	b=YhCvO8lJHEI5JCQoiKMU3MRgHDZoFOKh+CdxjiU53HZCuPgDQk4BawOzQNBmMFvXhJ2n
	 6SOBKACVGpqNV2J7fIpVfD/pVxdbVkmgV51STEH/+Ksve4AoXnsWUUY4ctUZzwmIGA2w/
	 1ipoJZxXcNpWNGD/HWkB1QKs9G5QXXcmfIc3wJiDIt305jLJMs5ZMxgWjNExZyE7omhAy
	 lVf0JzaO35BlKJM8zKsKi96ZOpUHb9GnUTeKOOtnBAa9grWsRgWxoqXFwDlPz/SR0EGQA
	 i9nD2U2dVjr19QieM5tNA/JERvM6TssrSYQn0rEmzoCL2KB/78Ncwm2O8/5fy5Txkgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
	b=Hlat0vagvPB6hCacsFfG2Fo90KF3VtPqngJ8pT6gquAmwwS68qpHNYg4luPSeVhlkBh7
	 UWmBTnio9XbYGggtIAeQ+RWa/rlkGr+0t/xt2pkCwrf9OgJQC3Cgatas+1UwYYOGd5GTz
	 SDRl1FY53EXfjK+gLxR4sur0QjtovVkb3YhT7vh4VzdgLU6lDUYZj7ogkdU4sKcdryVhV
	 gF+92yqacEVrQqkPS5wvjj568tXHPqP22jggrSXepNa0LpInHJG6yZkpcpmrLz8BKEwoc
	 2U89C99lfqGYaXJJ58nOWQVqQjO+QLTDEGT3t2R+WRBduiPU+kwksQJG167F8B2iKDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzx8TwOi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYCy7Z7D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB834606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB834606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzx8TwOi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYCy7Z7D
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0gwrK4194150
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:13:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrpr
	V5J7zzeA=; b=gzx8TwOienT9R7CJi2IMd/1yyPEQjsljXYA4Zu+Qq/X/nFnEdGj
	9xsJVApMkG4EXa1foeZ0pjIloBKm9R1RHK5VkIW3ll6VaUe9MoGAFJgtJjnNFkC9
	70gx2A6mteEgs7GYg3SkpatuS5hrr9KF3fF7prq+v9M9kWeDx4CpfjYva9ddzywA
	W9Qh4NKXNA4FURhNDTozxv26+cITnnnzeQleo9rNH1fh5YHrS1AsjtCV8X/F4RpE
	Qj+2bCG4Nf/222XN8W0RUcjksVFe51OImRfREBsDHE/eCY4K93D/VIyKEpRYFfZ/
	Y8HmOAWxgWk8P77H50ATz12P0ZLax1Oxytw==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer249-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:13:37 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-68039e1fcceso1726540d50.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797642817; x=1798247617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
        b=CYCy7Z7DBgIHW3adCvViLCkIk1AMFGD9DVX0lsMRFv3KUE0wGdl9us2gbglBEeiDz2
         VlX+YP3hnOo/vjuciKOEs0f5j2rwKJeB+V5QQ/qh70mXxAOLZe+/UNNy5ifbiBdLuLlI
         uYqdaxp2VLB4rHIG8B0mw8nYrL2sWAK0ZcWKMzchyXfLnu139jSkh5lDaiKE8+UOQMnX
         FRxBhZBkn7sAWAFJydPLguveLEENix9zFgIywRoGHJEUtQQL7k4UgJ+24CWPPYjtcGZ1
         PO6eFXzFPfaPa1JuEDjshvVAFdaSmPjM9O7reis8hkUN2Y/YN8SEf5TMJLYWPhGWxX/C
         pVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642817; x=1798247617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCuCfWre7eSytQ+gm1k/ifAPKv53LQkSrprV5J7zzeA=;
        b=0NSjz3rzm5cIdwxrtA3FFiICcOotSMxd6MwflSqTHfY4H95Ec4qAeEmJ+EPCbY3uoc
         ppaPtrAQ9bcK3JYKguwaRQcLc27xtOc+bAhDB4QMkXDr1ohAA3udQU6bS539ZdqXYmI7
         9AD+Pvh0KWU4pc+5kODbscPBcBVLjhPPsFOOeBiN4q0bI57wKDH42veAlIFT+ogowdz6
         HS2597cLROzjr5WXcEDg5AvHf6NOz9gWMhiZQjTL7MV0z1UTFOvqzls3Br8asgRqHsDS
         Knv3wfQJjGDUeolipySnyW+Oy9UoJ+zfSKW2bhuivY7DUWSd/4SQRMMA10JCTuD74oR6
         BOpA==
X-Forwarded-Encrypted: i=1; AL+hErFkJ9eTd3rEqE8Kc1eR50iHrNnp8XzO0+ItqBT+pnGGOnXZ0xt9VOdyZf/I9aZGAM93bsC9g5HHMwnpxka3@vger.kernel.org
X-Gm-Message-State: AB4q+uGYLJwTwRHVTmdR9QwXglGellMVt+sws2S9P0WDgG3IgiLNOs81
	FHbHh5h0QkP+gjx5wlVLbWKNWJ/slgW35WRqYNE8B8dDoM+E0+GXn/YdgSi8sjoVT64Cv1qK/YN
	2RUsNkf3jy73nE/qaBtbbAxmpnUo8bsusljvGpwJy/vLpPQ2arZ3HJmsKGXX0JF5XC+p0
X-Gm-Gg: AZFdTZdJFCoBmjuyDeqzW62FVxemYZwmwLN2ZFiQ04TPzrQW9R63MwfquqWN12IoCSg
	eR01b64hn/heyjBWZPsM7sJCUMeli9u46tG9rsZHK6OyuhWS7yvEfBOhru3hteHm6GS/Y1t3O1L
	lG9LNh+pSDrTaKjE8JfdccuWWcMTnaVS/TC+g3YcHCQMzzDuoW+PfloEaNSJc+63Z+V7RjLQ13W
	/rWnzieQ2Cw22CZoec4DMgRSDkAld+1Bxfm0TREfS2OWLxn/dfAHzVbQHKECX0JmXkzP7WKQHm2
	ZOtzOnf4fPGDeuemYn4zt4up+jFHs3zWmFZzA5VhNVrHf8XDbyODKFVW6v0j39odH0mGO4E3a4d
	sT++XVDJ98gvtdLx1FWFyDSYtjv2VUwdhVbCeDiNQMyjB9cz1VslefrjQz1/bLpyjomyalrAYKq
	3y62XtaC3HKPX8T7/rV37Aj9hGhzHmBFSUq/ceYWMsAAQp
X-Received: by 2002:a05:690e:4586:10b0:67d:a565:a57f with SMTP id 956f58d0204a3-681d26984famr412893d50.6.1797642816881;
        Fri, 18 Dec 2026 17:13:36 -0800 (PST)
X-Received: by 2002:a05:690e:4586:10b0:67d:a565:a57f with SMTP id 956f58d0204a3-681d26984famr412887d50.6.1797642816262;
        Fri, 18 Dec 2026 17:13:36 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6004sm70961d50.5.2026.12.18.17.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:13:35 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: hawi: add the I2C strong pull-up bit
Date: Fri, 18 Dec 2026 20:13:32 -0500
Message-ID: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KPljMpDKlRwKm92Ka2xC2EY45wEr3I77
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX/f+VJkYPWSer
 rPlagTX1JkAvda2hhtxOeVuPAbWVrP+zgZL4TQQ1Rod+GhI/mWeWEYOeAt5cOBGLxROxaVq1Qss
 bEJLj0cudYITPvpZjGklXhRx15PUiOAgNTlgQEVZnQJIF1AqHjSTrU/WhjkMdBowwu6QOInisPU
 3u2l7qJ6GgcSZ51i9xXmohBpzMUBNRdNMrrUo2o6aJNDpMDKPtHpLjwsXd82UDfJwJgCrm+ZD4+
 ECF3o7/AdJ48CAOTGZvRnO6vSKOURKotV5fVpO7vocfTz97SImn2psS2Wyos2CuCv8ntNM9dd+q
 dypwvkN5M1I3lxEuzEBzp4ZNx1X7+QOjtvbPMzNvp5y0kvrpvyjDWzWOntdz1ajpLllimTXZXkz
 p0EZ24q1E3WegW188WR23lS0wwNUrOKqsk5+6iCQ0GINZHmSfsPxP727bUCgrZ34xnUuUYbJytX
 3hYoTudQkEl/FWrQIsQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25da41 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=SL5EZmYx16Mg-Ehg0wcA:9 a=nd2WpGr1bMy9NW-iytEl:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-ORIG-GUID: KPljMpDKlRwKm92Ka2xC2EY45wEr3I77
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNCBTYWx0ZWRfX1UY75zUiCS24
 zDuf6YUAt5JdxrIMMtoiZZJ2gVYFq9qgG3sWmLy4Rj1ivUUGHNb4v1qynA5bkYfjauo51Tqg7vb
 xmcFZcrDcTpCUqLT9HjV1DTMkSGaLUQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190004

The Hawi TLMM has the I2C strong pull-up control in bit 13 of the pin
config register, as on SM8550 and later, but the driver does not
describe it, so "bias-pull-up = <2200>" silently falls back to the
normal pull-up. On the Hawi MTP that leaves the camera sensor's 1 MHz
i2c9 bus too weak for its firmware bursts.

Describe the bit. As on the other SoCs, a plain "bias-pull-up" now
clears it instead of keeping what the boot firmware set.

Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Base: next-20261218 (1c7085b7b1c1)
Without: https://lava.infra.foundries.io/scheduler/job/731485#L2024
         https://lava.infra.foundries.io/scheduler/job/731485#L2043
With:    https://lava.infra.foundries.io/scheduler/job/731486#L2034
         https://lava.infra.foundries.io/scheduler/job/731486#L2069

 drivers/pinctrl/qcom/pinctrl-hawi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-hawi.c b/drivers/pinctrl/qcom/pinctrl-hawi.c
index 91a17a1cc1..edc5b32394 100644
--- a/drivers/pinctrl/qcom/pinctrl-hawi.c
+++ b/drivers/pinctrl/qcom/pinctrl-hawi.c
@@ -37,6 +37,7 @@
 		.mux_bit = 2,				\
 		.pull_bit = 0,				\
 		.drv_bit = 6,				\
+		.i2c_pull_bit = 13,			\
 		.egpio_enable = 12,			\
 		.egpio_present = 11,			\
 		.oe_bit = 9,				\

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

