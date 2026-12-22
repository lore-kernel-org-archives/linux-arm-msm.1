Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937119;
	b=hy1+maAyRKlluEp/Ypwe3uSL1Lq6VY67UE2NK9AlBb2G0B4us77E+HLVlLr2CYNEYvGt
	 2nr+LdZI/c1HkWdgWR+Ju4CtnUG/eowCUFHXfCgppqvvzT+OucrCtXGUiuPv63dpkK0IE
	 YLyIg4MB0QkTk3ZC8CZUPKrYqDOb3WpcuJyoyIBFXifrDgQ+JF3kohvK7qhIYWiXb6eUe
	 UhpAk/vqhgmaw2l/IXsCcl45w0JvBWY4Gsc4STMCrcjc6a6JjBVxW5SsiXai+PTGUOxb6
	 ht+MjWzv/wWx/tivawL018nLZVJNDpKSrqoum+9JDg1c5fsxE3eeMVKRiN3MR8cqrug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cTAju0FI54ubGLBJVRgR9HmNr4lr7LJs76mDa97TbjI=;
	b=I/Z6bRhFJofy3HS22wWNFiU8xjgcvMl7G/0HexhJWs1uppZUpWBfYlfju11yP0KTETCY
	 IM62UuD3bnTLe2ErNPh53eL4HuYHo18rxwly9AipYy9YdgvmPbElr3tFiDE798HlY9iRG
	 4al3mlwo6/urXTvqfvOfOvKggMhRq20wfVKw1wFfwV+efScbk7xH01xzODq5XYNTdtnEg
	 TcZR70AaNldeXKbodConM3GTcMyT/sjbFdnGDYAxHFsy2Ixwc9j6BT+NqxGfRJBz/EKfr
	 UduXpEhmfCgmR2cmE/7kolW9NirbnyhmMF3dQNh3XDxHXzXvAmekFTGHKiei9PGyWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PSbUmx2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5h0aRJw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F88E606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F88E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PSbUmx2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5h0aRJw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BI7K609763
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cTAju0FI54ubGLBJVRgR9H
	mNr4lr7LJs76mDa97TbjI=; b=PSbUmx2bSYl6rn8UfG01AbccVmlwPFhkObCyM2
	TUebAOZmPXuOWlifScYV2I2jsnTzuFZpDBgLCL74G1SeZJEFJdu2ZO3y7Mn0eWka
	orBCcttyp65+J0Qfx1NJyhNtouEKFbTsHKk+mO2XkuE8xJsY39Rf5QN2SLPdQpp9
	2MVsTdSZuCcfBUjWhmxa4DPjHSUFKvpUCP3bn4qZb/rQNxb7sz0lJeub0bug0te7
	R7tvBqSEfR0SFsMqHnNOHZ7JoCOC+ACM32sI/JZRuPsqYvRia5gFzvLxUlPMQ/Yf
	AYpC0nyXusCy4lKqTD2IrjkxGfZSYLMHg/6MXuOviCRPuryg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t9aut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 10:58:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso7329325ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 02:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937116; x=1798541916; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cTAju0FI54ubGLBJVRgR9HmNr4lr7LJs76mDa97TbjI=;
        b=H5h0aRJw3BVJFI6nnLbBxmEepLqnXP/HKfrDfcPKzrUMqINrku6P2qhhDZgoqbqSzj
         4TqCwZMdHkxRoxlzLv/ArKg6C8IIksC5qTMqRTMJKUZSqf0c1LzdBOfkGv/LNQpvKIJb
         JZdgfQOS/H/CAEhzOCymm5x2KWxUt2PWNjykbKH8LfxsG0TspE6/PS0pe5atOOMWJMNa
         jsAnxSSnmD01VWn3SknOVaNc1DuhrUWp0rc8rq8hthNkrLrL+33mxuHOPPgzOtUtVNpB
         Sv2ZeK76iGCvzEeQp9bg6IO9f0Y1OhDDemO7l95il0x5qlxgPIKDkC8T5+PcrAM1awDS
         Uyog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937116; x=1798541916;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cTAju0FI54ubGLBJVRgR9HmNr4lr7LJs76mDa97TbjI=;
        b=spnnhEUvYnlwZDr5hmokXGLx6Lq14HbkCFsX4CVzedo7FTyQMXFT3Tqm0mv7BnAnXr
         9zwpQ4PmLZRE7sGnQsAj1fyDH7fO2XUrOCkNOsY2gBrmu7eXTf1mwtdr/qjE0JNN02oc
         di+ApNsXWIi/eIq+PF/GNcwLG890i66Yf3/ruttLppUL52Dii6mKkuQ+7aDx02ELuN9m
         M1UMjm7LfeIX+VKTloXuJMpW9UsthCcyhUkPuYnNj5ATssh31C4V/ez7Rla0caHMsaZC
         Mt/W6O1nZ+T4tekqvBhuVaTkMb+uGql1eF+8NrsYq32c+YjlwBKEonu0cAJuabbWIjJe
         t0vQ==
X-Gm-Message-State: AB4q+uEV0VzQ9PLUMHxeQogUkvBDam4lTf1l8BG8/YbvPjfDWf7oIPlV
	ycYmLJVkC4EovZPQ1M4UZgzuAcej1Yek+uVeFWIP8TgVLBxNnm37BYk5GOWOKA9t7QhZwp2qjZs
	6g31PxOttcqE+sh59FaWeNIFgsSFld+MAqygsDnqeeF1bYxP9aGYHEblmDHdEO/bGe6j1
X-Gm-Gg: AZFdTZczGj6y8oxYK7zHZ2R6Zf7Iz8tIqagaOFfIaK8hr9GQnUq/X8PxhVoj7Fcsv+z
	pPX9eBa75GHK9TqUpMRp36mmNR0PfO/JK4oum29tMJVVYA0g/b+t0E1tcHIfZk9hJdTP3YXNeKY
	1UaJLB+WHNq1Hw2xtW5mcowDvnkzMeRatBOF9UXZYowp2qosngpIacG0VxqKv++YiVSZbUexRGL
	TiCcglzMA42Y70uGgEljGhbeIlWnA8TVLSDd5gkd4dRUB8YjZM70BZEgBiD9ftMFi5adi9VejWJ
	9sZkeDX3zsLfYrgRz0aAUGK+5zUwI3CA+vx0Xn/Y63OI1h62TpW4t7r5S/obxCVxHYGfIcvCiQ2
	8lqAJdOk5ynie5OFWxMO/Okjxp8Uc5+PeDD7qzzbc5TG2QnaiNUmA+fDRJOYWYkpWRRtQ8YFKYz
	MksUNEE5q0oqH76tce
X-Received: by 2002:a17:902:e5c6:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f7721290d7mr13767135ad.35.1797937116067;
        Tue, 22 Dec 2026 02:58:36 -0800 (PST)
X-Received: by 2002:a17:902:e5c6:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f7721290d7mr13766855ad.35.1797937115565;
        Tue, 22 Dec 2026 02:58:35 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:35 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH v3 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Tue, 22 Dec 2026 18:58:15 +0800
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMdXKmsC/3WNyw6CMBREf4V0bUlvQUBX/odxUcot1MjzQqMh/
 LsFXbiQzSSTzJwzM8LBIrFzMLMBnSXbNr5Eh4DpSjUlclv4zqSQCUgR8V63NaeytpaTrn2oLD2
 lHTdGYIwmBw3I/Lsb0NjnRr7ePp2m/I56XHHrorI0tsNrUztYd18LZLsWB1xwDQlKrWJxzNNLS
 xT2k3r4Qx36YKvMyR+chH2c9DgjIIPkZApQ+Ae3LMsbnGalEiYBAAA=
X-Change-ID: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=3453;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=Ebysb+cgbXLagEAYVI7Vjq39ziL6WFbOdslK5H5uNaE=;
 b=ZgVipQOYuytlt34kgahz6+Br+4Q5Uv64k49eIm30AJ22b7MHav3zDEjQs43HxrrVwWSqz2FOb
 56k79H1XHfADbKd5GcWWV3yA3txq0Z19EZjmyFd0JrbzNSWAEPSJiqA
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a57dd cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=JfrnYn6hAAAA:8 a=aFpG5b1UvQVmqxsDi7cA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: cE6uLAOvXj1mdihH_a5xNzFaehNKay-N
X-Proofpoint-ORIG-GUID: cE6uLAOvXj1mdihH_a5xNzFaehNKay-N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX7TCmwSfHuPQX
 vJXCRnImlBXAl35ABsEEy59Go8Sxpw10b7O4qjhHrX/G6Ss26355vcZLnwbLSKOEy0NLSn3Z3Eq
 wayr1RU4qwqvogd+6zBVLWDDVQObbro=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXzNd5k6V5y+9u
 KM9kiyoXbpsn1uonVniOs+ptcGfCOS7DXIkJo2FDnfwvUSXo/VCT3YUL16MtXTTD9Qod63bRAuO
 MoCwYV/EYxSSqoSYPbDGJi3AWuDY+FeI+bpVAdNwHXr6i99Di4vcD88F3C8sdWIFU97VJgd5oEe
 XgErr4YIri4ih38rtDphMmgL37WOMjCr9D1kcr7YabG9mYw2fQQL18lEu6CJtHL1Ovnx3Yt53Hu
 xgxLwullcRYH2FCgbYaYs7ULp8t0t4D0/0jnp4ezBkolpPTwhi1qysdSuFkqXxrCh2ehXpCLIHl
 rBvjyulZkdNTt9Mw92s6ENq//MIurFhLMmLNnTuRFEi36pnhWM0OWjIdt3hMt+iYbUPRcwAd09A
 2ss/iFtfma7We3kvMTgv1Lq4yWT2Pa50pigS8LHaivbQUQVLSzryo6WiiHpwExe9NvxVyKE4W1F
 sqO6M/W8th1LrOHZ6ZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level from
the SA8797P mode table. Moving to the other domain once a level is voted
isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. The first set_mode() can still pick either domain,
even after phy_power_on(). In USXGMII the lane rate is the same for
every link speed, but the firmware scales its bandwidth vote with the
level, so the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Changes in v3:
- patch 1: add Reviewed-by from Krzysztof
- power_on(): don't vote until a mode is set, so set_mode() can come
  after power_on()
- set_mode(): the first call can pick either domain, even if the PHY
  is already powered on
- drop the hand-built dev_pm_domain_list for the single domain, use a
  helper instead
- probe(): drop the redundant active_pd_idx = 0, priv is already zeroed
- Link to v2: https://patch.msgid.link/20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com

Changes in v2:
- power_off(): also set the genpd vote back to 0 after dropping to
  the lowest level, so runtime resume doesn't restore it
- probe(): return -ENODEV if the single performance domain isn't
  attached
- Link to v1: https://patch.msgid.link/20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 293 ++++++++++++++++++---
 3 files changed, 305 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

