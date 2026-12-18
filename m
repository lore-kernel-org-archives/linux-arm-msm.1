Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579872;
	b=s/Ds1pWktcyeTFeK+4pXqiStCeHQEf0Z+rx+1vZERq8oBnl8k3YMvKrwbFNZz/WGkpsW
	 3GUsEaCLgfIiqaBWBWX1vGh9JKV8cmc22EDI7VOAZp/Nb6s3xlwUS8UMY0WqhLAXVxTjd
	 n1C6Otj8VAFno3awtcQ0gDvXJX53ZS55xElFPxnKxsEnwdhq2CBhw6b5e5kgfDl9VhIMr
	 tFWMYME5gTdi8qoug2yIun6pR6zf53YFbhHBdLPADo/3uTvAGGB+gwfztFIlHaendbzAz
	 yF+dzNkM3df50i5+SosHiYbLu3sUJUiuJkp9u7lHWzMODnzcD/RKnSXWK8/xhXiOQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
	b=T+hhuv5CLXOClJax3Hc+816xqWPfIB4ykQHSFSYx2c8eudJ2TWcMK5zJb2y+krD0tihK
	 6LlWPfqBHWjv/Sv0A3fsjmDk+pMNvS1VJp+ME8BStc0bZ/5GQwIb8AN/qPkBNOad4QXwk
	 THr5ZgS2cGbFP92Qpdr8c7tUVZ2AaLrIsq8TTJ5PN2YmsmoyMXWgpkJUqEVYVQWpekeLm
	 Z1C9CCiYxofmZkxiSSe4PiaFxpW0u0VHM2LV5Tk46fVpLOU8w+WlEDCOBgfyfKFTlFobt
	 PVhTVesNiLhyv4B5qnP+wRJa0TeoNilE/qdoigFaA0hVWEvlhvwtqAY5SWsrEhiV/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJEMoVEc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F05606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJEMoVEc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QAHj1837221
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=I7Lma3QDf+yJ3fXIZQUWLx
	r1nZ9Mb9caYgDGULshrN0=; b=ciE5b5y0BTtwIByJYQyfAXH8lxdnddLNCjLpYq
	RV7h7F3Vb52OBvHwECrgvYDON2LsVBcuFarOx2d+GhLi+cnWN6MizA2Y3p3XELJQ
	ksTDJfr5vnOrezON9fLdN+vK3Vkerl/IlxYsZOp3WkfCVVLiGu5YUsY7iGyiQ+4R
	hwfZIecRCJlECjigTG2MFLpScm1lKL4F5wmj4RCy7yi2/Urelo/c15AW/puucDhL
	A3DN+5y//VZaD6fS75XVqKs5lMCeV+n07OHPFl1uCDlHiZK3KeJuDSbOJutwGmjg
	6jsyAUASPTL79zwQI0zkZuzOHbuWQbAQQ1WqHzFOrr1h0kbQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1fmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:44:31 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso15963675ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 23:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579870; x=1798184670; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=EJEMoVEcsmp+WKzK56ohZQoSdoedCInN9ct0S48GyQ7xg1alCpswvD9bgUqOaDbUmu
         pHcRDUjBXpzKaIPDZS0q4uTwhlIMfPkSWb36uigeR7ZFlm2kotOhumpHXcywkbcFtNjH
         a3966XuS+b1RjxZwxsBwVBBDo8Spq5k0qjk/mXpjzbQipYUgFz0RkNhcPLGkqsv6+Oxv
         Am14p1w53a/03zfsuTaxk3/FsoQROnYckM6Bh5wuHj3RjI9cTgpeEMofZnHAm1y5OZ4U
         xZuvW+gXZ5krPsEFLoIPHLb6/Ek3xyX4XW2VyrewNkBJLeBnqNN84a2cpxefQuZqP8qD
         43TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579870; x=1798184670;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=VcC2bgl+fIzS2KEdSei9Ogt4y3RSAHMiKbl+JdxKJC7vROcr+1uezDwCk5YpFmFrDn
         FJcRAgRx1QaFs8zBIYFDUrepzunHJZxLh6ufNN2IlE9kjRcwtsbX/up5zv7tKf7K0l/D
         6r/dWrg4V5SDOPKC01t2qAQsWDrQoShVhGMMmRlA4TNvJ0SRkAKWAsNK66amGpP9U6ym
         LQwFZXe7bYSxVf4LqizOcuKEXZfh2F+UJlxdxzFov2VcoA0y4zPNQ1myznEIUaQdF9cQ
         AoibC4IdH14uBF7gqlawADEY8lphlF6uLbhly7tsN/gU2foPY3dytDsgHf3DmqfK4kIG
         Yvjg==
X-Gm-Message-State: AB4q+uHJWZRZUpU+d7sbkMYz9c7sPHFimFVEwtysaEhAf3yQ4wUFwyXT
	NLCWyBcxbAY/LNNaF8u1SsKxejIFRK5xMGhk4ki/haZ+sWWCq6oBdJis2R1mMQ/J4WzBHr3X9KY
	KiYN5u5pR2158214sIclDDqY0IwKMZmpvX6Hju6r/V8gJ1dGQDS00uPYVLbpTEG89kUIA
X-Gm-Gg: AZFdTZfDCy33Es3yw6TaveUsjr78XkjWtrS57dRpF2+2WF5j8eWnrQfSGuT14QcgJx5
	wtZCcGUZ6QWNNG497o2M4eWwsANV5YmzopPZQZBFfwVJhTflBRhtRT/ZISAAuyLOQmzk76i3z4L
	8M7JEXrqdcB2DGXrDnXevf61G3BFWd1hZvEGERdlxbYY6WFGPJt2ypCYppP7Zu8pv0u/neN9cLW
	JMzma71Jxv1G7b0djXIeasj7zkIIWf0Df6qoPWaVrUZR7KEZ467qVTi4+q1n6IyO6l9NeCwgvjC
	/9o/4fFXm4BGNKWGjv5RynRw+f+A4zHzOp9rOyLTohv72KxfXpqmAE3G2JX87Gmy1M/DssQhWqI
	OW2RkGbdbpxXRl5TSskWJtcUhJ3KpIZxWA7k2zoDEGaeMbi63gSGEfnnU79BxzRuKmYKz/CPNCp
	69cwcss0WMy2mesuJq
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850505ad.5.1797579870405;
        Thu, 17 Dec 2026 23:44:30 -0800 (PST)
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850415ad.5.1797579869910;
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Fri, 18 Dec 2026 15:43:50 +0800
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADfkJGsC/yXMwQ6CMBCE4Vche3aTthJRX8VwgHWKa1LArhoSw
 rtb9TLJd5h/JUNWGJ2rlTLeajqNBX5Xkdy6cQDrtZiCCwcf3J4fMiW2IamySSrTHZtTM3OMDjV
 i78WDynvOiLr8ypf2b3v1d8jzm6Nt+wCOLKCbewAAAA==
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
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2088;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=Aln3wf2Jczvjp8BrgEZEy3QXWOhT3VX40odiJbPMyxQ=;
 b=MJzYb5gGZbYd1jIWu8ZhJZw0a9ruOsdPnB1a28deSeA0xQW9LUGYcrI91/9x/Mo5fEnx1ZfVQ
 yGfYfhbYtNWDxYDnfsPcd4E87xS8Z4JZGWsd0dR56kbiLWrEANZiTGy
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24e45f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX1diDzpOMBlDS
 0GKbRPlfL4nwtKZe4hslC7Zb79mGxDAPvxiEAurwTZNdc4YP2q4mC5ywimbZMslpyZNaH23icvG
 +xQMJJ5kMU9gC3ikZu9p58aXmitiUlmjdZUg1ShwaV6QOl6MaI0bWK3NFsXDY+OJN+9PphQI1XN
 Yxsqt6SAM+fe15FRmZuPCQ6lheQNmt2d+I2QjdUnL5FyVIO6RUS+lZGk/otIeHMZ2JvNY+8z/DN
 0FGmvp9gzE9UffBMrIPAkFKfX+8nQv/XrcGob9frD+401UZ4BPvyCW6OXKs6wm9Pkq04z6IAoiD
 dtkuqtOM73RNMJN1juyy3C4RE7SuXRX0ZW9TkWeYbSij9u6olNgJPjM6DpW5j9f16XbhIMZ+fMC
 PNww/aRoXZd5tNTWT5bpwXbXY1tR5rEUEfp4I9NDrIhg5Lga/BA21riOohCYdW46q9KkTBXnsEc
 ucJ6BPBw8rjaeFjuPXA==
X-Proofpoint-ORIG-GUID: 5t-KNS3dts637AnKmWrQhCFRtuY7t3zv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX/SerMhS9GEqx
 pgTHuh/8J/JUy+qQPDW1/BDZVps9lqJiNt2dz+93uC1DiKWk2jkTSeBpxfUCm6IQqjF/P+cvDiB
 tLPiJRcjWHoG+OkrhKIENZdMSXByITE=
X-Proofpoint-GUID: 5t-KNS3dts637AnKmWrQhCFRtuY7t3zv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level
from the SA8797P mode table. Moving to the other domain while powered
on isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. In USXGMII the lane rate is the same for every link
speed, but the firmware scales its bandwidth vote with the level, so
the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 283 ++++++++++++++++++---
 3 files changed, 295 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

