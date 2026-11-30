Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022840;
	b=ZiLCBEt/qzIl6Km/wNjw3oeM+LPFNGLYgwhfV2RvOZAn03o1sbKWsmWTma2Ikckx9T7z
	 6Wcn+MSur7sRvaZjANjZZ9uiZ1MU9v6WD6mbP1EMV2/OdrzNhmuw2NoQAUSkqHQcJYfbd
	 fBxCC+332S/DRl96LoAn66uVLwYP9Vtv+ch4Af2tOoHkUpzADP0T5b7IYQ2RGUEhhGPJ6
	 aFrf1pJLLAENEjrTK3/9/YDM6fKJWCVSj0IeV97h7au8OgdKf/VChdmym3+e+TuCDiKMb
	 xr47Efrorn1YhnZTn63d6XcCCgEUr76TjssH/ZOZEw/HnZGF/x9KGjOcIVW6uwUP+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
	b=q2OvMtBp6UOtovmDZ3eRYZk4oI/wUQgk5PxAwEEgGvlu6kcT+xFxxGjt84b8zu+xQ7eV
	 pm6g7X2zBFYMzWIAxzJakO71hhUiuYY0DUNqvZMVpKbTT6s15r6E4khnZ3rOJlAN/MKM5
	 u/jcsGs1bSiRUYqbS1LfMUfG5H2zWe5VmVyQgZ0XR6U83jY4nDT3Fg7404Duirm4fPias
	 pM3tzVKNtLHw4+iqcqswqn6J8ZJRawtK6Le/YlrDUXH6TqjBWdK3ug8azGqAZAtfwJIyK
	 Hz9azd/UQH6FNjY96CBpcf7ae8lbmQHag2LdkIgQrHROOiU55GuN59oa19sBNneARFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy4joX51;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V64jxQue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA09606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA09606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy4joX51;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V64jxQue
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gi9m2450076
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ub3F3GPSkz/1mwPMKquMEE
	2rUk4RA1Hv/4507A9U0js=; b=Cy4joX51dQhPmiHQCvAWysNvksNZ+b+Tdvv2fy
	wRzpyl8pJsMmZeNp8K+I2zy6P6UESXXxi9O9hMZZkcqhtqcR0ppRzyk/4V8K1Hrs
	+3mdP5LvTAi+WmMlRkwK6Vjx/5/P7C1Wz9PT8WvMtW2AIplaw16jMlR6oQw6YzIm
	fkjL2AtdBhU23a2CYfiqDBwzOl0pyGjD2qwTTWpKMy0P6IcadzTnQQ0BfcEGDnAz
	Mma/irbmcTZvxSnzLcutfGLGeJjjoxAK7I0msRRHp5BncGKbNVkENIgYHfQ83Btc
	9iDe6uPtJtGJ56AgqY/62I/bKHuf4d2+iTnrwL5B//HMVjZQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgdcm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:13:58 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b647bbf87aso7680532b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022838; x=1796627638; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
        b=V64jxQueuKZVbnFVatpFsSUPal1T2zUJpGnFo9enGowmw/PrdO/rJxIKlM4O2FkK9I
         7/pqQoqGanjo91R0lTmmQttTuFQNjiplZqEj+VJP0ax2UCpWj1lBlW0Kw2Sii6u1HUzR
         ZjatTN5UPpj0H5J/nS8rRaw/G957TabR84Od1wPrxGzXqoA7NvLoBKJlq96z+iksZNn7
         m38lwGqYXFyU9yftGrgPTTXeAF0So5/JZuAB7EH8Z9s2yxnZmKTw/jlO+3pPS8TWnace
         Ou+Q2+Sf3SfO4BNZHL2ZeBDif6TvRzGgiwoEBy0+txJzzuZu6pGY+7LSASXY3zZCjEO4
         mJYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022838; x=1796627638;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ub3F3GPSkz/1mwPMKquMEE2rUk4RA1Hv/4507A9U0js=;
        b=tu9cO+h7srE5EbbhXA5lwWf1A+rk+lvioA+4D6ZOSZ38/CEmq4pE/rSTeFkTRHkRHe
         //sMhLJMZKCDOkZKAuOQBMhpAz1Tx10v5a95SAQq3OK6kTCL+NGY3GdjqkyOXFfv1ffp
         hzvtBF8QDNUhVkQjSs4br1iaGmtG09ZupY+3GgcS1I6RXYwGAcGBvIMo+HZzZyA3aZGp
         OT+7+Gw/UOYSSsUFJHtU0Cq1n9gbsduyHIX0SDYtABbXblRjppTG+HPPpuPVSpztBowZ
         /y7YVh9Wdmy/je2OqGeNterghu3F6TkAAiEWZBIlznimHQagiTFdCiQfbhLJ2nGmUgDc
         qdhg==
X-Forwarded-Encrypted: i=1; AL+hErG+cDxhakncgBXjfev7lrgOsWEQh4rQ4x1jPBCxnSjmbUAZlm9cFAlVolEAhbX3lEwUEXoeSBYuWk+sdtOO@vger.kernel.org
X-Gm-Message-State: APuU4Z/0G3bLdSY+XPfTLmsTdrCiHpSn/DeGYCKX6cx83Qh2sCAzNYWq
	Wc3t3fI1aaC5jRDS1y9GMvviRJk6D2vz49rAMhCK1Y0JBEnEgI3jTAWbAuH3isbxYBz7MlxilxV
	G70bJunnAv7Q8iK8zPGKU6MmF7S1lTpsEMSswpsQ/b1uS8+QEMsYv6kjMSJfGFz4LszPQ
X-Gm-Gg: AZFdTZcRojKARBWocSTlhM9vTfF/sPYstzeQBUV3M6A3OTDuzoZlsePslzEPqc4An7s
	AJihfrQFxw71IbEwZeywpipYsKiI53Hqz63gEhHpcXdPc/qtqdEBc/tc/Mg+EPq1cpPPg6Ab6Bo
	NLCybCNfNwPyj/hy9iS11wzULCxJ5lifMjOCI4Vl5EZOoK5Lr9c2imxRqeArU6yg0YrTriHQ8UE
	elK+Su4TZawgX62JN+9PltuQGQT5QzkecPG/RZzGhgq0WINJw4bA+zPha3hHk4t1pi+35BI/pgz
	Wiwa4xRqeJld7ifyV5/9Iv/Loepw7dtP181q0SFjEtdC6Bww4kFXQfvyHBrYSBoKv3x9eRX/AOD
	hc+Q7SK0tYTdbaEo4GG2NJoLjRZDG5pPAe6RQana0lvfwJPyRf0dPfUo+TqOyNH5a1iNBA+tawn
	LqtA==
X-Received: by 2002:a05:6a00:1301:b0:881:be70:4490 with SMTP id d2e1a72fcca58-8c87c38b63emr32577279b3a.28.1796022837584;
        Sun, 29 Nov 2026 23:13:57 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:881:be70:4490 with SMTP id d2e1a72fcca58-8c87c38b63emr32577260b3a.28.1796022837038;
        Sun, 29 Nov 2026 23:13:57 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.13.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:13:56 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v2 0/2] soundwire: qcom: force runtime suspend across
 system sleep
Date: Mon, 30 Nov 2026 12:40:43 +0530
Message-Id: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHMhDWsC/4WN3Q6CMAxGX4X02hE75/y58j0MFxOKLAEGK04J4
 d2tvIA3Tc+Xr6cLMEVPDNdsgUjJsw+9gN5lUDauf5LylTDovbaIqNVYhk7xOyqeeSJZW6JBkdF
 oTGUvVD5AbodItf9s3nsh3HieQpy3Nwl/6T9jQoXKWXTnQ23N6VjdAnM+vlwr9S6XAcW6rl/wn
 SPQwQAAAA==
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=1921;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=FaWlMqAeNgpyM1Q1bQyvXnyDRPTsQ8H/96/eZ0zcBdY=;
 b=R7IKaT6jvgyJpJ7S749Fnb2R+5ieX4QTYIzweSq2uLqFU2MBI+H5NVBzYQbAuWWW00QIEP/of
 cwmzuzvotysDX2nKpmZS7dxfDJ0llRLA1SxuX+InkquFmzHcGabdNW6
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-ORIG-GUID: i8YqJ2jNX_gQTNkuGshbdv8NwcjHyzqM
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d2236 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lf2SAlmimfXzYKA688AA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXz41JTt0Q3quD
 h9Qd2BK1IFsy4kACkgs7ZmPm46bKwyAlObDTS9AeQkIR8rONLO5FQeFy/2ECE8sldyD2J1PFcIl
 qNMaFDIc4q7Mbsg4uZZCzP6f49w1Llo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXxYPRVWgds/dY
 GTpbBL5TciGBeWA0M1H8McnSp8ottjZwgGCN8f3lvR4kDbeuHuShll9jz88plEWcmDSsTLBZFZv
 2zVEZWDYKpI9ce7Sv5q+ZwdkxwGsKk8eI7tS1Lq2hIEoobxiFDDMv2qhJOsjZmv6jMiTPECAjVM
 SLF1OcN2bbUMBl6sPmsymN3XPGTMzHE75Oozor7kb0nSm1P1wj6i6Y4Y3OzL+L75/iE/Mj2A57A
 XtnfqPSTMos07HXY+bsLQWXS6r4YIQrdwWLR/PnQq9NjZXsds/Fp6uU6CEa7xAA8stD9WMBGKwR
 UME6ft6GCBehWsiWfiZHPYpsUHit6mgyRT4rC6TR5KCVQsPDWEuYpDPIGcdmTIWhjadEx2aYA1x
 RhJe7COJ+j/Vmq9hyCaQgmcgXl+7GThOzVWtQN+j2Ja6idOER3KoP2S/E0GMoDOpVyGUgNWfZMw
 cwlgb2gU8BSk5a0z5dA==
X-Proofpoint-GUID: i8YqJ2jNX_gQTNkuGshbdv8NwcjHyzqM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 moves the PM ops to the current macros. Patch 2 forces the
controller into runtime suspend at system suspend, but only when the
bus supports clock stop and no stream is set up. The no clock stop
path is not changed.

Tested on Glymur CRD (WSA884x speakers on two controllers) with
next-20261123:
- s2idle entered within the autosuspend delay after playback: both
  controllers stop the bus clock and gate hclk, and playback works
  after resume.
- s2idle entered during playback: the controllers are left running,
  and playback works after resume.
- s2idle entered with the controllers runtime suspended: no change.

---
Changes in v2:
- Add a patch moving to the current PM macros (Sashiko)
- Only force runtime suspend when the bus supports clock stop and no
  stream is set up, as the no clock stop resume path and set up
  streams are not re-initialized after a forced suspend (Sashiko)
- Leave a controller that is already runtime suspended alone, instead
  of disabling runtime PM for it early (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261112-qcom-swr-system-sleep-v1-1-a61a83f6475d@oss.qualcomm.com

---
Gopi Chandra Sekhar Reddy Kanala (2):
      soundwire: qcom: use the current PM macros
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 46 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

