Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590093;
	b=CKSMf6w9rYvyelM/lMmmGsMEdYIKKOEYXS4F7FZgWFMbOtj/ZZ0V7ErV4sN3Hqb7+opD
	 7ZzT5V4ZoxJ2QpiYBaztTfQ3tNBBNXCaBZU8+NUS09jbx5q8iQJl8YvSGdTNMVoBhAQSO
	 xbFd2LrByF61bEDhZyDYmZGimbKjbwmorZ7rzh9t+gVUkXKmX0ZZYkLp5Ib44UijGtht1
	 dNDAFDy/SSKwxq89Zp196m72a2yqPQPVgJDMWQTIqqaY8BCq1OaUyaC8LnJlOU0gQSBDu
	 dTGu/iJ/bAlTK48UHHeIlVGMlE1EeufIqbix1lAnFM+NCnBcmIn40MHxapt4p0TJqgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tkk9nMi/rzoFmOV3/VHDrRZDoQ2B1HK7Ih4kxfWmlmw=;
	b=AmZSCZg+cH4f1vjuW+ILj07XiElPe63gRkNAdxR/y59sztkz7MArjKbKgwVJdVRf4t4j
	 67q6pfIxGz1REIv70lEtbUvmEcI/V2o6vSx+djL5hG/GmKhnHVXvIWbT1R5y+U4xq74v2
	 P8ElhryjTMON884HSCcdAxcIo/a5aEvR7h42jWpwvUplHNEDUcs0Kaepcnede7IhPpK0g
	 QkHugQpYqOnzadBhlObURtaxt7fZa7/mtLgo+tSCxkoU0Ngv+LRWqCDsbSRr9uf7cZaxp
	 O6bqBedtXEEB8eluFy6/rEz/eEJGwQKhfMFlpiFRmZgU9ygYQNrzlTzcgJZN+OA/jKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQ+bVRLc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8ZoU8qG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A792606A336
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A792606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQ+bVRLc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8ZoU8qG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q70U479506
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Tkk9nMi/rzoFmOV3/VHDrR
	ZDoQ2B1HK7Ih4kxfWmlmw=; b=CQ+bVRLc0kz2SNiEJb1i+uFmX3YjnbEirZaqrZ
	pCTQ5AUzfu0xkAg7dOTcfnwDDeALMPdEP97v1u0MiQzNhg6QkS46hm0PZBq4go5L
	QiuZhBSKsDko2Loq7j10ZdkU8KXN+YFUglVzb97nwxYzgvUsVk9FE7QrvHVhY3kH
	LFTQSSEW28roEKJvAblcAQdRe7z3qXrdtNhGXiSQfNMGpbElX/6XoNWSCMB0U+Bg
	xvwiy4lW72QfHhr2nwLDE+2bU+M/ZsFl5aPpAEtVvSJnJ2I6iSGW9LZx4AE3J04J
	xnGhwviBygdzvBj2PWqQINyJ/QzJfYV8aWQ7yTMDRToGfPvQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb822-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:34:51 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87860so2174750c88.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590091; x=1798194891; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tkk9nMi/rzoFmOV3/VHDrRZDoQ2B1HK7Ih4kxfWmlmw=;
        b=M8ZoU8qGVGC8QrQWC9mog+85rmVa6Uqn+/fdebE7wWMnM9ayZ9afWana7zQBo15g8U
         TmAQCNnWDWPbE8Yz6xf3BSOP3ihxBTFZHCdOeJQ6lX/wv8AKacPeBfCjKZqlDAWS5f4o
         2fjkZeecP+rN9g9RkUfj7CkODEPhLIAx0NlVQF92tclewWZdsmpl5YPySoXf7iJs44Nq
         kRujStcftwPT4E8qyddeKSuMSWglSMHvZyXREZYVR+1TDXLi4Zyz5TSij9wZA9K9a1/r
         ilGvoG8jmv2P30HNrKX98zV3hGgXPQpuu3g1VceGNqbOhfwmn85Q8K13cyUpImqnRZ/C
         Lw+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590091; x=1798194891;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tkk9nMi/rzoFmOV3/VHDrRZDoQ2B1HK7Ih4kxfWmlmw=;
        b=vzUlTGaZIf8u0266d1v0RRWPLOhf5idUI16BPZVjWpLqvwfbkk3jEcccbv0Q75eipL
         /dV+9aZfWlpa3qSZplaKmqGKv4584a0DiLK6HEc1xrfLeIJ/vcZLf1Wm1nmDwbrxmxG2
         xA6Svg3K/6MlgZbngmaO0DQIATcQ36WEr0/5wULhnAYmRxBLHNKofssTVGLNRPAxzopl
         AUTOjeDYUTKBXy5EfW81PzZV7IDrardCB+MGpN711GjhnEE1RP9N+M3qwkBZegcbcAoF
         4MuuwKsPzQ2NJ0BwXNQAvxtz4uFly7PtaSV1xuueXbL1qcH7j9fQd22JcIlquPtypMFR
         o5wA==
X-Gm-Message-State: AB4q+uEQOYpXKpxoYCNMR2aBX+1UjLViuMFqQQ0R5R5zkPYcaPIFTjRi
	l3vhb6dQ98lECjGXapIMCFwdpm9kg3C1jxyY0zu/5UXxwNwOGwhLXmMCeDGTHRlIj6XDoixC3rQ
	v5ytv3nKw5DtPezk4EzyOGX/Cf3+GpwjCAdH/LPFgcTzkJ7Ya1Pynyn6QJMqAPi86xmp0
X-Gm-Gg: AZFdTZcubFyJZJyWLRCGJYYHawQpNoijpZa9rfM2HotjOQTdWjzM6gQ0FxeIb/4vmcL
	i2m0GWoU09WtMJjOtiqJitzz/yuSbQXCyKb+F8bth1jODsIiAqVCboTCu3T/f+BHTbucAPAApll
	s/l/T3AHCExhllFBXB2pm8KXujcP9fiHSDbIe5rPmpXIWgFJY/hZm5IMlSlXWQEao+ufriQ95uc
	d3hI4zuPx8hJs8tqX/cXBGT8Bzj2At1HI++tCGEPoYiRvP75LB1MJ+FqBiJO5ahjgwpPJRqKm9d
	aFBsRfO3Rya/0Cu/gtxcM2ZTcJD1WvzP4RpnlCISHROyYsBAi40os7g2gDzU2VZ1FSEfqpL9JNG
	c++rWFzgrvjnbaUURv5vJQNPVVsbwsB/mnSHaPw3S7aUDHaQUdZ/x5/p8+6uvXtRX8Bl+Om9oY1
	un+IIVYz3IN+iRPpxaI870cS6ySgSzTNro8YkL
X-Received: by 2002:a05:701a:6958:20b0:1b7:72bd:c9b8 with SMTP id a92af1059eb24-1be9406da9dmr1512571c88.4.1797590090660;
        Fri, 18 Dec 2026 02:34:50 -0800 (PST)
X-Received: by 2002:a05:701a:6958:20b0:1b7:72bd:c9b8 with SMTP id a92af1059eb24-1be9406da9dmr1512547c88.4.1797590090062;
        Fri, 18 Dec 2026 02:34:50 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bee8bfe156sm3687407c88.10.2026.12.18.02.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:34:49 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v5 0/3] leds: leds-qcom-lpg: Add several fixes
Date: Fri, 18 Dec 2026 02:34:45 -0800
Message-Id: <20261218-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v5-0-ece4e9005d76@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEUMJWsC/6XOTU7DMBAF4KtUXjPVeJy4SVfcA3Xh2GNqlL/GS
 QqqcnecggQLuojYWH7S0/vmJiIPgaM47m5i4DnE0LUp5E87Yc+mfWUILmVBSFpKVFCzg4vtmvU
 ToZnqMfQ1gw/vHMG0DvprA76BOPV9N4ygDGa+yK3GqhRptR/43k2jL6evHKfqje24MmvjHOLYD
 R/3k2a59r51ediszxIQDqbQRBnqQvnnLsb9ZTJ1Gmn26RHrETP9Yoi2M5QY4qLIvUZfcfWAUf9
 kVGJ8KSU7l6FR8gGT/TAkcTuTJQYtaatL5xHLP5hlWT4BwMRIGzwCAAA=
X-Change-ID: 20261103-led-qcom-leds-multiple-fixes-and-pwm-fm-support-3a04f85c60b9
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
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797590088; l=7985;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=5MwHbS582IzO7mVY/g7NPCd7KChsO39HqGxEgJJugbk=;
 b=HlstRWjq+j7GEMDOqilIeNuNUhN4bJDYtJAuidbAR2Jn9rAiE9aQDu0qar4fJeI4Nw/dJhJYC
 RaUGw1SPo/VA8I7MpuCRANHbGQ1YThhJnop4ixnn17yK9l+QlwltvbK
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX0nLyizSGTHyJ
 JIvU2z5Vp40Oe+sr2OLImx0pEW3u8X2yCzXoykQO+Fmigch8xnfLflhVoXMJnTQGdxffc8X8+xq
 lulxJw4MGaKCtcTYnh0qsgYWMeIj1CgGHPVs/NJsMCioFFAa7VLgKDH42nQ+/2SWjflDvsgVtA/
 eFL0zr8GTj+d/gWGqo70mVNIkb06+WmeGjJYjEwkbZBfJ7Z3csu1TLXmP3U3oXGzhI0vqlrfkHh
 xFEr2g8/h+bOqJq1VFK6RPrMjgXWBMQ0TjIRUeZrtxyRpo2jAwms+NKacf2IuyTU1Cjoix31rNW
 uyo7MjCTisP6WhXTiFDC1tKYrhpHQpPlzzntd5GTDcG9l1D14airCGcpyTEFjzj/+LUGJKlQPdW
 NylQTY6msj761r6I0YkPde2gi+JdZTW6t7dJM2LVIPRByZkdEpPZf0pxpvZ5UK3gDXI9xX0QLiB
 NmthrjCFUVYWmi/IXwA==
X-Proofpoint-ORIG-GUID: moetnyoCfjIeLLc6Lr0rZpFEvb-23cx1
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b250c4b cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=bC-a23v3AAAA:8
 a=nuT9xs-3FIxkeJ_-XX4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXzu01SseER2FM
 qsa1lynr0PCb/sdaxxsP39BbRJhKFCGQjEjL2MRxQ9L1qHOaHSd2OCDIRm58ZMUsOPbThCJfoMU
 5k1rtYb/drmoyUbcwvaileUgGsgyVVE=
X-Proofpoint-GUID: moetnyoCfjIeLLc6Lr0rZpFEvb-23cx1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

This series of changes combines and rebased these 2 series as they were
changing the same driver file. It is easier to send them together to handle
the dependency (the PWM frequency mode support from the second series has
been dropped in v5, see the changelog below):

https://lore.kernel.org/linux-leds/20260716-lpg-rgb-color-balance-fix-v6-1-b49d51528f61@oss.qualcomm.com/
https://lore.kernel.org/linux-leds/20260827-lpg-pwm-fm-support-v3-1-88ae5208c57b@oss.qualcomm.com/

Also, a new change is added to close the discussion in here:
https://lore.kernel.org/linux-leds/20260827133753.GM770273@google.com/

Following are the Changes in this series after the combination:

- Added changes to scale the pattern when the brightness and
  multi_intensity is updated while the pattern is active.
- Added a new change for explicit LUT ownership tracking to fix single-entry
  LUT leaks during pattern cleanup.
- Skipped LUT allocation for zero-intensity multicolor channels to fix
  comments from Konrad.

The change series was tested on Maili QRD device with pmh0101 in these scenarios:
1. Tested the RGB LEDs by randomly adjusting the brightness, hw_pattern, and
   multi_intensity when it is working in HW pattern mode, and the LED pattern
   and color were confirmed to update correctly every time.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
Changes in v5:
- Dropped the PWM frequency mode (FM) patch from this series so that the fixes
  can be merged first. Selecting FM by comparing its timing accuracy against
  the standard PWM mode, on the same channel, has these negative effects:
  1. The period is no longer a monotonic function of the requested duty
     cycle. Lowering the duty cycle below half of the FM period at a fixed
     period (the usual dimming pattern) falls back to the standard mode's
     shorter period, which makes CONFIG_PWM_DEBUG report ".apply didn't pick
     the best available period".
  2. The output duty ratio is not monotonic either. E.g. at a 50000ns period,
     a 60% request gives 50% (FM) while a 48% request gives about 61%
     (standard mode with a shorter period).
  3. Any request with a duty cycle at or above half of the FM period, up to
     100%, can be rounded to 50% when FM offers a longer period than the
     standard mode, so a "fully on" request may produce only 50%.
  4. Switching between FM and the standard mode disables the output, which
     glitches the signal.
  5. A channel left enabled by the bootloader has no cached configuration,
     so a failed first apply can't be rolled back.

  FM support will be reworked and sent separately, probably selecting FM per
  channel from the devicetree and dedicate its uage for fixed 50% duty cycle
  and frequency-controlled consumers.

- Fixed review comments from Sashiko:
  1. Free the LUT ranges and clear the cached pattern even if stopping the
     pattern fails, in lpg_pattern_mc_update() and lpg_pattern_clear().
  2. Recalculate the sub-LED brightness in lpg_pattern_mc_set() before
     checking the LUT space, so that it doesn't use stale values from the
     deferred set_brightness work.
  3. Start a multicolor hw_pattern at full brightness when the global
     brightness is 0, as lpg_pattern_single_set() does, and document it.
  4. Use the maximum brightness, not LED_FULL, as the full brightness for a
     multicolor hw_pattern written at global brightness 0, so that the
     pattern isn't scaled to about half amplitude when max_brightness is 511.
  5. Set the global brightness to its maximum value when a multicolor
     hw_pattern is written at brightness 0, so that a multi_intensity update
     keeps the pattern running, and let an explicit brightness of 0 turn the
     LED off, as for single-color LEDs.
  6. Restore the sub-LED brightness in lpg_pattern_mc_set() if the LUT space
     check fails, as lpg_brightness_mc_set() does, and use a scratch buffer
     allocated at probe time for it, instead of allocating one in
     lpg_brightness_mc_set(), so that a brightness update can't fail with
     -ENOMEM.
  7. Stop the channels in lpg_pattern_clear() only for multicolor LEDs;
     single-color LEDs keep their previous clear behavior.
- Collected the Reviewed-by tags from Konrad on the LUT leak and
  lpg_pwm_get_state() mutex patches.
- Link to v4: https://patch.msgid.link/20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com

Changes in v4:
- Fixed review comments from Lee
  1. Updated the LUT leakage fix by simply checking ``len > 2``when detecting
     palindrome.
  2. Updated to use BIT() instead of raw shifts in lpg_pwm_get_state().
  3. Updated to check ``ret`` with non-zero value instead of negative value.
  4. To avoid forward declarations, relocated ``lpg_pattern_mc_preflight()``,
     ``lpg_pattern_stop()``, and ``lpg_pattern_mc_update()``. Also added
     ``lockdep_assert_held()`` to all 3 functions to ensure ``lpg->lock`` is
     held before they are called.
- Fixed Sashiko offline review comments:
  1. Updated usage of ``lpg_pattern_mc_preflight()`` and check if enough
     LUT space is available before replacing the cached multicolor pattern
     or recomputing the sub-LED brightness.
  2. In frequency mode, if applying a new configuration fails, program the
     previously cached configuration back when the period is not zero.

- Link to v3: https://patch.msgid.link/20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com

Changes in v3:
- Fixed the review comments from Sashiko
  1. Avoid ping-pong compression for two-step patterns to prevent programming
     an unsafe single-entry LUT range.

- Link to v2: https://patch.msgid.link/20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v2-0-2e885f60fbeb@oss.qualcomm.com

Changes in v2:
- Fixed the review comments from Sashiko
  1. Replace the ``pattern_lo_idx == chan->pattern_hi_idx`` checks with the
     ``has_lut`` flag, which is also used when releasing LUT allocations.
     This correctly distinguishes a valid single-entry LUT from a channel
     without a LUT.

  2. In ``lpg_pattern_mc_update()``, scale multicolor patterns using each
     sub-LED’s calculated ``brightness`` rather than its ``intensity``.
     Document the resulting multicolor pattern-scaling behavior following
     feedback from an OpenAI-assisted review.

  3. Add a LUT allocation preflight in ``lpg_pattern_mc_update()`` to ensure
     the complete replacement pattern fits in the LUT before stopping and
     releasing the existing pattern.

  4. Stop recalculating sub-LED brightness using LED_FULL in ``lpg_pattern_mc_set()``.
     Scale the pattern using the existing calculated sub-LED brightness instead.

  5. Update patch 3/4 commit message to clarify that the lock in lpg_pwm_get_state()
     serializes register reads against register writes performed by the LED
     callbacks.

  6. In ``lpg_apply_freq_mode()``, preserve the PWM_FM_ENABLE bit when
     disabling a channel so that a subsequent get_state() call can still
     report the correct period and duty cycle.

- Link to v1: https://patch.msgid.link/20261117-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v1-0-7a862240683f@oss.qualcomm.com

---
Fenglin Wu (3):
      leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
      leds: rgb: leds-qcom-lpg: Add mutex lock in lpg_pwm_get_state()
      leds: rgb: leds-qcom-lpg: Fix LED color balancing in HW pattern mode

 Documentation/leds/leds-qcom-lpg.rst |   9 +
 drivers/leds/rgb/leds-qcom-lpg.c     | 427 +++++++++++++++++++++++++++++------
 2 files changed, 368 insertions(+), 68 deletions(-)
---
base-commit: 811324a0480318c72c662f66b2f895998ded4be7
change-id: 20261103-led-qcom-leds-multiple-fixes-and-pwm-fm-support-3a04f85c60b9

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

