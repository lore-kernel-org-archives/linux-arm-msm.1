Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839623;
	b=u808oN+duxKHoYQ0ffxkbQluE/QcDf6DT0qIJ2EZRKQPGU9HBc8dk4m3TWFJ4j2sww//
	 9NjwfbbqmJ3Fy1ADXROyleN21FBhLmCVu8rD1OMpJVBKwXUBG2byqPi0No50plOClw24b
	 N/Yo8UCW0VzvBblzeP1PzQxufzitWW5FYKAsfF900ydyQyHt/yXgz3avAyR04UkcfXOKT
	 vwr0YKG7KCmsm04QwwXB2qjGx9VOrTwUgnedBUde2pAawg19TcPSTkngnwwrw+qNW68oD
	 alc0N8x4PTGGoaPJaOXpssuC5xUDwIU7LuB6qn+44gFyVysIa0xsOjpymBosZtEfFoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
	b=YGFvBX3Ho4Fu58ByqcdlLe0z0DgJoduPXXodArMuFdptqb3PHxTKJOH5dEXbm36/rK+N
	 UCOP9PzfJR5YH/YBCb0n8h3p1b7I/1gyK08PH38i7p+aoZJ9dcghguqRi4VMi0nlVHjha
	 SeDyy0VAe6Wpp5M+DDJ23ugrRM6nXN3jutTUX71ouWCQnTV+THLmeIxmtIVqiwp/WbXcF
	 SGPPBJ3Jt7M89Zc9v+5RM4Qb/jKHXCVJCIy/36M4XwE0OjChiCcW6lG2LqRHH6spUhfE1
	 752YGyE/k3xjVVHtoYOfHXtb8fQ7d/kull+etxgzfgWoOg5iEeWObwtqdIRBttokFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oERCvLbo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EZBtfJq/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A42F606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A42F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oERCvLbo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EZBtfJq/
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pIiR783931
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7qfQwsbvBcaPZfTUo11Uaw
	UlpAgICAX6wBt2giyAZYA=; b=oERCvLboa7sn/vAKrKi00bu4zOuZULWa7hOsHG
	miSySse7fVxYM6FACnEnP7MdQ+4eUgYcztE48EXMp6pqs0D48jfj7JzCuuRL57HV
	gI4NmFE/fqOLvtFXp/85gZKbMOtvMk6Mm9Re4+FtL7jn1MGz0FNze1J42yvBx90b
	3IHJ37Dj8f/PCSYgip9BAIw3ZeovvegtbLCHON6DtjUYPlhDCLaYgYBre/UdGAy3
	TyYPbNey3Tvq7Y7v0Ycq1xvLFrRpTWoHbNE4f0sqLyzXv21Y0qz4d1iiyl9U+f5F
	kzSq/ctKrHifxMASgoHPNRcS/dwV/FAof1kIjV/J8binQB1Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79w187-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:53:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so3274072a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839621; x=1798444421; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
        b=EZBtfJq/g2PgP7SDASmaDomdFmngu9DBwVNUCB5k1yJkp8tPS40xuMTiI+q6gEaACa
         lpdLGYtlowCELlgxpgPeV2xG3j/kYAejDjen9vxa2LDi9Qp22hFA7E4BADcD7uwr/3fc
         Nvt6WMhGobO42R3MAJinlBtTeyrvcdl8JTD8Y76jCSCBwiXMSm/7GbsDMIwQndLOL76X
         wD5m83diEJ1QzggfyWYVqZQ6MGHSGIg9N2EsFOYLYNQOj0wGFP2b2yomMbFM7YPcLLn+
         TRRH/wkxWU+QCm2jexzWZxI2Q3LeDrM0cFASjZX7h+mo4R+2Wq1MDSvsSAobZE68wO9M
         Z+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839621; x=1798444421;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7qfQwsbvBcaPZfTUo11UawUlpAgICAX6wBt2giyAZYA=;
        b=vPtltcbOhr0lYHJhcvUVNQV5GR70ldP6pNaELfJFUm75yfdueJDy+u67nGfswpuakx
         Q4KIo83kV/T96Y6JoZQxfY52Dpbckd4tykcsuSJ7zib553Zdo1ezLEBRdLkCAFNR/i8W
         9736qVFA59NbkkWQKn5pEtF5JyOtILA4/oFRmQ5Q3DDDy+eSqH8QSHtbs5Ls8FPXDqJq
         31Ci0Tzf77aCJUUPuHjIUnglTAWHoxIfxi2MxBYdiUkzgWnj549zFWuIW9OpikcxCEYf
         Jgkxt8cGw09Ll3rqf4b5eFYG1fyTnqgkfqu03FhPuNGGGJSXV9/aE9PTNCrAO9kbGoSF
         QW6A==
X-Gm-Message-State: AB4q+uGkS3nbtgO53QLsu+swoXllDoVI/vgTT9V8t9ZDx7DLFgcfxyE0
	rYxB2IC4IsodlRtfNKccJ4uqqvmCckS8gXcFomrRzBwzqWKsmTk32MW7W/MINqATPy9O65Eten+
	3FIUJSi0t3LKtLNAhrvNFhW3pBgWKoxr3gN+ISr0zRN0603xtmw66rD1O8KlzHZNuvUyl
X-Gm-Gg: AZFdTZdHtfOSkdQACZG85Hl+QdeO/HO/mojyY3CqdslNgN9RgPxcKZCUww5/NfvQYQ6
	oJ7YOW9AxcOAFKg5BYtqx6kpF3ZHQH+Kp3J23ljCbls7uwQ5IONUbF6ZGOaYU1wnabELDRROBna
	kjV6pdJHKADHPnKhJsI3WTlw0nWG8774+l+1eb6GJyu8hTBep/lA0Ss5HSYVjiq7UZ4hsp5V6g+
	muzIQGbGddR8suN29gR8QXXM6onUJL5sHRF/Wi12sUI9hajUFlotd74zU0cgk88iLwciVAepKxb
	5audX/iurYGjQ/LetqGKXIjsgJXqkhGtbGOygLRjAFp89lhbOdqYH1g40DBtr+eDXjYgvvgNF7r
	QJaoJpHf6KNCMY5sQaud9APypaB0AhMeQAoEMZRb81H3/6sJHAwferqWlYTDa88Vb4ZpJsmZuaH
	tlvYlgsrUHlvidKjmR
X-Received: by 2002:a17:90b:5111:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9b3d575ccmr3732977a91.52.1797839621507;
        Sun, 20 Dec 2026 23:53:41 -0800 (PST)
X-Received: by 2002:a17:90b:5111:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b9b3d575ccmr3732957a91.52.1797839621045;
        Sun, 20 Dec 2026 23:53:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:40 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH v2 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Mon, 21 Dec 2026 15:53:13 +0800
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOnaKGsC/3WNQQ6CMBREr0K6tqStCOjKexgWpf7CN5ZCPxAN4
 e4WdOtmkpfMzFsYQUAgdkkWFmBGQt9FUIeEmVZ3DXC8R2ZKqFwqceSD8Y5T4xA5GRdDl8W56Lm
 1AjKwtTQSWFz3ASy+9udb9WWa6geYcbvbGi3S6MN7V89y6/0ssvxrmSUX3MgclNGZONXF1ROlw
 6SfceDSGKxa1/UDkv6YkNcAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=2853;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=UnVx+79Rs/dxJ4pcOz0QPZqylU1M+vDO2AmJ1uGytbU=;
 b=rcR9eGfQ7l3gmCvc9ju4Lul36+kHhAXgkGhQomwB1zGmCRYUXIh0aMC7tp8kpvtJXHd2gUZ7A
 dUy6iud702oBS1Xayvvl86dJWjZ2U+M/Op9ODbkmc7KRXcm6w4yvqxC
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX/0z+fqZoinIR
 fzz4QEzLW/wQWPeOkIpK+xsliqZ1ZbAx5rQQGBJJXUIK/xvROWktNUJOQmU/CnHma7mbiYv5cya
 6XFNsRHT6ADdf91p81rVDj+cdLjT/r8=
X-Proofpoint-GUID: -6v8Js7QN855EcQ4Mnyd5s3hCyCevhwT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX8yfRedz5mYpa
 yERpHsWwD1rE/ue/nrzWPdCSvuZyGiNVUtYyCFsu343+0vxero6qdnUqVT13M1DiXkqSwe1ijEX
 pKSEKg7YXaGgcaUWHj7WqZRLFaWNrA95DAaQirnt6JPQUIKD42HPUfQKdIwW0rB3SKCHOrxcB2m
 6By/K4ts7XEeTHJhWs58a7DM18DBWJzXSE7b2zWSxGHPNrGyTzMRJILqKbs7E1vOr09r0lakSJf
 jq/6UxzAhwRUxrBe0NRcsqi/oCInqvDCAWHKAc7EC6QvaE/JOBo1u4hn3Hh1Uz8sZ9d4Jqrt5X5
 9UM9Yq+nA/USR2DMCqJCOqXPWAgBpDPD2wzFRkRLsLgLHc6y6aB3+SiWG8AK/XkFy9NycE2oZdG
 B4NeH6SDWQetXf+vfm7/PbKlTRdUWajCWNz263euGzfZ7wZVbhCFBt5IirK42qGOjHuspquE3k4
 2ihQtfs91E8gbSeajxQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28db06 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=JfrnYn6hAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: -6v8Js7QN855EcQ4Mnyd5s3hCyCevhwT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022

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
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 292 ++++++++++++++++++---
 3 files changed, 304 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

