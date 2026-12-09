Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816673;
	b=IMnuCKyPFauO3ixbUujf+zzrtBi+maGynhtKfG8ekKI2nlvDWgmC7LsYpkLEpU64VV0O
	 HPrrprvuisccG4ut7Pao6QI5V6+1f6FKKp50GY9E6Mw5JuPu10W631u4MDNYGdvK2NCn7
	 1+OfgzkfisDQucuM6Rm2SmxUvSQqOIbcv2A9yNNJvbx4ko9WFid9Lxucm792PNULYX2ZR
	 bYqhVCpkQCzeLIbgnSUGQradGh/vKqcNlMp7ejjeWZiPsPT/c5x0rd1JA5n7/4Azw0lzc
	 z6HLihW1UZmC6/95/4kPK+lYRUoZgL69nc3rJkWfQoJN4BPBOOXMSMr6hL6je5tAg7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816673;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
	b=bEWF2kyPhGedVbNDp2/9BP3JF+e4Neh/ty8x693FHaDsk/brOb0vjFngTFg/wg+Xrzt9
	 PtALcgu2gHKdYknRVy6oeQlMtAoO0inBJKX2i9dW6TnT8ZTDO053X103OVPqF46Numzes
	 D0UdkMStcIVuejU9bd/U1jp8ZGm03lTyySRfQ8lFXpnEMVIkHb+5EV7YECr//O+Tf3TsA
	 3ggQNPO+IWGTWHtTOiAHRloggiTsxRp5e6bd5SXDulsmYbRlh4DntTKqePDK3gCevhiQs
	 /iA3tsbMIvICZzPn0eGRGZfhYYS5LjL6bTTZQGeFA+SRFJI6z4cz4D9mxE3tDcwSAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSOU2S3d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1W96EqF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D741606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D741606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSOU2S3d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1W96EqF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASTWH1499287
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5Cf4lHaWNntX360hNAs6KZ
	SSYgQOabBor98NVGgUBpg=; b=MSOU2S3dcu0plHzPSrJ8v1S/5WwxGvFOAmnZtJ
	hQdfYk3e+nPUn4Yy5p+37R9GmY5SlZYv93Hem+TH77jDC8Qs7mdTSGHWMIv3IrW2
	LH8CroSXMHdfFl7nyYNXTGgw9qRSxs4cj1r+L6UyIIuNM90aTh4C8zg7BuvSazVL
	AID266H6+7hMOLZNyftr9aJNdIxq6PEOOR75KD9WJMSm6dSXKrmo3jjtENCJ+0dk
	WGDw0yop6howcbAgP2a1cXciWQiiBVa8DhSVKgEMXCAHQ6yKIp1foKQ/BhURCQF0
	yXG7PwNrlEQfv0vBsoVu3wcdFs8Eg6GlWq1/WStJwQ2wMMXw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1bcv7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:44:31 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so113600241.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816671; x=1797421471; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
        b=I1W96EqFOAASlZQfwBwEd4ywxO2HHxAmMmi8nwf9BbT+fZ1V0VCyEqlGz0ZmM7TwMq
         /U4e/ufoc3mC0FTGiGnffSZYPQ51gLLqVzG9RlkhNC+VDRW/gupxtkQY6rp1wu67Vf3o
         vtWXv7adxq0wnlSLa7vIrZDGKE0DNDQL28cDUiTLGZwpRbT1o3OKAsqWn8yorTpzN1bm
         cSja1qVeQytHSL7IeANYvAhDoPJCDBDk7n/SvBscFZaDcSwT6U1qQyWpOw12gwYhdH9/
         /vYC5MpPiDtWzOy4HXqeM9Oi3djcuR1foiG7Uzqth20AmWMfIpwygf6txkwK5UAVDFBx
         nFeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816671; x=1797421471;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
        b=bzo6+Ix6bAUlxeMyEUowtUsQYQRgYHHTDiPmseTKdh5GoDAjeZPukJhRfXtH9+xY/q
         wsy1Z119PaCRs/pP8JZhM3Fed/eD0wHfnCqvgEqY1ta0m4x14MLfUj/hhur4fFfruCa1
         rMg3e+LNEGdSJuo7TmcfnVyd3ONGiQ8icqcTkoNgc9xXgwFvxF+dpzYjUxgEncpsGD0q
         /d+xYIN8qE70VRbZhDOjvB/GXuZd6h6zunWT4WQtHXS1QcWkTCC0Ylwdb16JKop4MNLB
         a3en5FdMDkyA5flaaLZAEeZAlOwsFYtTcaXo63G4BZoPCXjvvpunBDe/Xdu6AznuUUB7
         GDBA==
X-Gm-Message-State: AB4q+uFKcu3hxi0yQQKRAsRwldsRFNgN2tROmNY62t6XfC2hrbGVr3NA
	PGdB1lJ2qoT1khkMpmIKeWItWKaDk3ssCMSl8w+pH815kJb0zLhF8lmxTH8rT0ICEDU5GUZqmXb
	BETX79xS0PmwLcWz3n7gVCYJZ8fWJwJ6uL5wFtVFPfr7WboBAhjojPZL+CGUUMnUBSYTk
X-Gm-Gg: AZFdTZeRWAMvE0QKsGmRus57SMzVmHHrjsnfguWuL5qY1NoKwNM9CvXTmGM8e05ysy/
	A6arPVjfZJHBa8XEMrJCX8a5DDDLR4g88z/PBrZom7wvd6cW24vcoF+gFPr7FlI6FW8JMph3XHp
	hXnBdcczbSKa9kALbAOj689jaND72CTicvV46OM7V36AtMlxCQV0HzSueVDn2tLrspJBlIJ2ryE
	YpwkM3vE/S5oKPO2O6L3XmqcivqJHtorMT8s9k0rhmlO+F835pCT6GM0HU7TmWnKFVTuxVnBaH6
	32qFJk9M1imYIS6bSwAXgjGy5et2OWwM43G5okttI9oEREjLGZZGY9QQJ6C7KAIFR5HF4gzku84
	l/E5QF5K/XkHuc0flyvIWpXo6EjEQkwB1QtzivvJOFEq9V1UbcGTlBg8=
X-Received: by 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7db48ada915mr617722137.3.1796816670295;
        Wed, 09 Dec 2026 03:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7db48ada915mr617715137.3.1796816669666;
        Wed, 09 Dec 2026 03:44:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: qmp-combo: Fix orientation and mode changes
 with DP in use
Date: Wed, 09 Dec 2026 13:44:19 +0200
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NSw7CMAwFr1J5jaXGQKVwFcSiNIZ4kThNIj6qe
 ncsVk+zeDMbNK7CDS7DBpVf0kSzgTsMsMQ5PxklGAONNDkaPZb4xXXRhGsqaHtXVDPkPne7YtL
 A+JYeMRR0Rzr7k/PkJwYzlsoP+fxr19u+/wChIBvNfQAAAA==
X-Change-ID: 20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-13259419296e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3843;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hifKQWfK4kozDH1w/FMDJxIJzzARhJ9EfZsTuXKG0l4=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8XUP1y0sG5xxYjZ3y26dsKvI2ydEhqp3e13
 E/pgw3J8SGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/FwAKCRAbX0TJAJUV
 VprND/936003wNcltVYvSyF5dw87Hw7+GqbuuDKWE/q8BNtwo8o87qIDBAUUHfFZgj9j4sncW3A
 AcvZRrQw4UJagWffnzsCNrwwCM2a7tCfEheZM14Agq/5jUYbHYv1eTQaTZ4FqjeIiZQv8hw+/PP
 MccFsw1z+8cHpadmIq4r3pQmvjN/Xne3YskZdgufWIUzXa8Q03+a5d3QMaDXHh5li11ODDDdC1F
 aU2sMUvt2YJXvbZEGRWiS+RzvI3tuUtr73jvFvl46xYX/cvYD4fX4VfByYkhxw0aXSVFf79eF0c
 Me/a/KhmBvp+nk7x80uFJQfOcNiHLLJqfjmata3nGlZvp5pax8AB+qpLcM8o/O4Nwf09blkxBfe
 gAToxW6wUM69JgBqLyY260hULbb6OqmIOEBdj+Mfz/ihwfkJA66dv+kvlUuWrCjxm90ksCENkFs
 N2K4uP2OUuin/5ts5iiQzwyJ6i5DYuXBsh3LC611qG/LKjBQsOTNuQDjBcTag3fGbT5lZpYYIA1
 sUf587zZzLpJZXuOpYf6FxzVww/VdHTaP3ZUBi2iIJRuPzsIwoJZvHByG2ljaOANYoEazkVuH2Q
 kAwujTDv2x1FvUsfumb8X2iGVAyifvu6Xr3/u3Kmx8BKpgmQfmDcltEDEmaG+7JWUYPrAi4vD2K
 jF5oQfPOQ6z+pZQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: wl2ILnAc-YNOYJo-a1CRY_W1fx18tsAK
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b193f1f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=LHAcOd95Bph-h5_C354A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX5XAA50UBgW6M
 IB1WiaB/AKWTiQlbpEtNRLaMP1VoKLv1cyqosND73YDK5syGZmXb+cQW8f94v7nJyib6vissxvu
 JhNa09A3xrPbuym/0pp+rTMihbHHtNdtqIFH8ePMsKKBFSgfuzECQvsSZPg83Q4doy8bENH58Je
 r5Q/SAbmodqwNCk68JQrAh0FZgs9wxfYYftStcP6FGyNXe6LFF30WuiTV2EhEBG55wVq2seMGue
 zueInbB3Af9ywYbLaCoONUICbS8+m19tQMCK/BPkkxazYxSwD6VrCYd0O/sBfKQaAvAjw/7BHdQ
 oAU6S6i2cTB6HVaYlScAcYD1LeRhkyqVPW6MipUB1c4jWNuAW4ms7tDGAdwi6PIHG64gCAACAF8
 lK8HtjEZE1NiJUu3W8KquCiLLmwjuzFj7AARWQcw6uQEeNyern8NusdpVZflPxwcF74NPaA4zhu
 Yq21wukzjU/mS8X590Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX7MKcEX5o6qZC
 cZcu5xof2yAjnEEIpTzwCuAoRM/2yJi+c+HOyFMI7Mv66YbkC9+CQ5jmlde2e7yGX/gLuhPIfAP
 ErL9+NCCdm4xDRPc4zUNv6l/eAb+a30=
X-Proofpoint-GUID: wl2ILnAc-YNOYJo-a1CRY_W1fx18tsAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043

Unplugging a USB-C DP monitor and plugging it back in the other way
around, before the compositor has disabled the output, goes wrong in the
QMP combo PHY in three ways:

 - an orientation change powers the USB PCS back on even in DP-only
   mode, where it cannot come up (patch 1);
 - an orientation change resets the whole PHY under a DP link that is
   still running (patch 2);
 - a mode switch requested while the DP PHY is powered on is dropped
   instead of being applied later (patch 3).

Patch 2 was seen on the Lenovo ThinkPad T14s Gen 7 (Glymur). When a
USB-C DP monitor is unplugged, the DP link and PHY stay powered on until
the compositor reacts to the hotplug event and commits a modeset that
disables the output. That takes a few seconds with GNOME Shell,
measured at 3.2 to 3.7 seconds there. Plugging the monitor back in the
other way around within that time resets the machine.

With patch 2 alone the machine no longer resets, but a monitor that is
plugged back in flipped within that time stays black until the output is
disabled, as the new orientation is only applied once the DP PHY is
powered off. That part is dealt with on the DP controller side, by a
separate series for drm/msm/dp ("drm/msm/dp: Fix unplugging and
replugging a USB-C DP sink with the output enabled"). The two do not
depend on each other to apply or build.

Patches 1 and 3 come from the Dell XPS 13 9345 (X1E80100), where the
same unplug and flipped replug of a DP monitor ended with

  qcom-qmp-combo-phy fda000.phy: phy initialization timed-out

and no picture. That the PHY was in DP-only mode at that point is
inferred from the monitor having no USB function; it was not read back
from the PHY.

That failing USB power on also ends in "already disabled" and "already
unprepared" warnings for the pipe clock. Those are fixed by a separate
patch ("phy: qcom: qmp-combo: Don't disable the pipe clock on USB power
on failure"). It applies independently of this series.

Testing:

 - XPS 13 9345, an earlier version of the three patches together with
   the DP series, on a v7.4-rc6 based tree: several dozen unplug and
   replug cycles of a DP monitor with alternating orientations. The
   monitor came back every time and the timeout above was not seen
   again.
 - XPS 13 9345, this version together with the DP series and the pipe
   clock fix, on a v7.4-rc6 based tree: 9 unplug and replug cycles of a
   DP monitor, most of them with the orientation changed and one of them
   after the compositor had already disabled the output. The monitor
   came back every time, with no timeout and no clock warnings. Nothing
   USB4 was connected, so dropping the pending changes in USB4 mode has
   not been exercised.
 - T14s Gen 7: patch 2 in its earlier form, with the sequence open-coded
   rather than on top of patch 1, together with the DP series, on a
   v7.4-rc6 based tree carrying the pending Glymur patches: dozens of
   quick unplug and replug cycles with alternating orientations, picture
   every time and no reset. Patches 1 and 3 have not been run there.
 - On top of linux-phy/next the series is build tested only.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (3):
      phy: qcom: qmp-combo: Keep the PHY mode when changing the orientation
      phy: qcom: qmp-combo: Defer orientation changes while DP is powered on
      phy: qcom: qmp-combo: Defer mode switches while DP is powered on

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 97 ++++++++++++++++++++++++++-----
 1 file changed, 82 insertions(+), 15 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-13259419296e

Best regards,
-- 

Abel

