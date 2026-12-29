Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539329;
	b=zJdKkcj2oYgVSpej3WW0bYAX0khTiW182P40lRm75pWjafXX1u4QEqO9Ph+r8vKgU7mn
	 mS7e7is5KDoTzvzXflKe0lGSsoCXT9kLKQE3OaHj55eG35bekn2Ob2P8tS+o53lk3ZST9
	 bJSlcckmbUNo2ccu1SMVlLVgmW3juBlV0+sHfgKAuaBvc1wqBsz7/3gcLJZDZ8cFqNaD7
	 OO97g1eykt3K/J2rVrmt28cUPYeIG7kVQE1QeANFgGyT3LWRApXBELqRLhuPklZViDg/u
	 7lORwblZAouIBnLEf+fugcWtsBQuzGqZXLDL53kbjeEruHuPwpalDhWEWYcS6wdhrrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539329;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hm8PcfGZFd73kDMOJf9JU0XKijLAOIgwp5O31Esb7v4=;
	b=bpose14jLnr1l74xuhKLuZJQcUJ/YbQAX2xgPpjGzQt5azakYq4iB7RO7BBIdyekGcO0
	 9IXBTNg97cv9ozTcaSIbG9GQyUWqkbr/OMotvGGgMP+VThNliR4GoW0GwM+KNwgVcdC4l
	 W1kzO3MqhZwU98EpLbC6yHvan4yYVwWcLV4I77Qoj3/xP2Pi+DK74OpEUzTd7MMrERkM5
	 NF3M3I8ZkZhxcdK35hLx1SHtaAQx73jjrgUGfy07gwNKhuLBzHJKffAbwyHN4LKwUDBoG
	 ZoG0HxZe5rChmEguRoKOVaAox7s5QV8FAzY8Ic2GAfoH6BQ/3PNeKql98YDUjuYp8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IZM+OUIr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQQ6LZJ9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C815A606A330
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C815A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IZM+OUIr;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQQ6LZJ9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kQie451012
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Hm8PcfGZFd73kDMOJf9JU0
	XKijLAOIgwp5O31Esb7v4=; b=IZM+OUIrFo6jKyKaGh6dXcLWWjRi8vaGI1Vp4C
	iuxnTwWHvg8yGHlc/Nv9n08gUAtkQMWpavIGlpbk0ZYCLlFepeuGM9MySVe1hAGs
	1GU02wvqZiAO6pYej1SAZYHfMmn/jVbea9YSTp80Af+1U3IV11EjzJxAq6TVKG5K
	IFbgcWQxNgwLbnbjpwdLLcgXPqTD9HpqMYelyUW52nOCiD3rmZDTotKAwo7vFVe3
	i2KAmhuLCP9hzQaecQ241rvhS6PYJVR/UzM9/TwJA0C7UUI22zq78kleqiv+iXFy
	SvUHoginIDYsMYmcMa2aMpLXkVHCpMb1aNGPbHb3Ibo5SqeA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58jbs8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:15:27 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f79fd09dcdso49229275ad.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 02:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798539327; x=1799144127; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hm8PcfGZFd73kDMOJf9JU0XKijLAOIgwp5O31Esb7v4=;
        b=JQQ6LZJ99+A/2SVxaTW9bMnlHtVR0hUB0AxaN9f43h4saRGS+h4gcRJfTkWDM6iQQm
         7ehN5kKmhW+9pATHV1HnBNcTbCqrKj0/AXpdhVvgdrhHDz8r9UXdWm4AuoTin+Bojq4K
         y0+IWDGjZ1vf7dUAs4J5T5EP1TH4kTrQDRsa6jaTmlzcBvvXq8TpA4HblIzFjlemgWu/
         lClzMVym02haEvB/zX73Ob3OTEQysGotPi4rj7TlKIL0ZdzH9Xf4bEEXX7MavsAF56//
         ahnib5bNpjixCUWTqXnMCb2UcnY+9QAwEaLzf1OGMCkZAtEsWMxcRlj3do0NG7f4+505
         WM1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539327; x=1799144127;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hm8PcfGZFd73kDMOJf9JU0XKijLAOIgwp5O31Esb7v4=;
        b=CMMfZdQBD1lP3XoydInAYahJ2OHo9BPrnSz1d5d2kKGzK7x+JNpWQSCRMe/sWWv5QF
         ecYobUh0qbHgvGHLLJZP2WgXRM8EFrEayHWylOdDiEOcbR9L0DM4gnoJa0UyV8g/eR6X
         Z1FdNs7UJUTQ9vMu0+epovqBfLZsZlp6C22DwBL+RqK9xn0UMywKd9fwbPRzFSKPDN69
         dwvTfIAf3jQOkpg1Bb7ZzGLI1De5mGv0l4AvOH37i8ducbFQvBhq3ENUVWw1/5958Ghv
         51RG/wKItuFnEMNj9z1PhnzuihhI9FtPQyo53UYgn+Qp0XwoWayF5KhV2C3zxt5lBeAf
         kmrg==
X-Gm-Message-State: AB4q+uGyhL2/sF1bTyjnTrUTkDA1/FhVfO/M9JIFAG83lEoY/1aqEP90
	sON4RRudKHZ6Q3rnRKLvYRsk2NMEUNBGrO9NMU7+YZEfkN4t78DSlzo3134WndGpp1BenUAtoe/
	2exUREA+85M99/fuxHxp6KJYcAvpPeJuqLBSPLOLukwzIgl4vDNeefIhFhcCksGdqIv4=
X-Gm-Gg: AZFdTZdU6hDFOSKb0oLVQpIilJ+weHWoNZaqrS5QV5wSKUda337LRs2kKIsIWWZssEF
	qZt6aYVVwnOP6zsDqHS7X/vVBpofC8g6BvSsfxPwt7pUTBgRXa5MsFXlKrUWwbjThanR+B6uhOm
	VBi1FCZm/PlCkPfrNZbrk2KIak9jHEmAxzYRx2k/j/XPmimz/sLmqi81X/P5rwsjKUQY+Up5FAq
	ZxBNwsRVNZCgjrhcRRnUynkZCwKRAJGNk6Z+jEZxZhMh9PbhqqDWuK5lhDZQ54pEFBBpqfUC9Vu
	02FYLuTru6R+FTAnZf6sp42glBl4V6HmgkJ5WrKwWryFzyvuzn0f0EDTeVkjbe2q/RF6oN+9mwL
	SvNu9jnXe7p0aWiFz75Wd/ZK/pkWWSGaLp9bXjyW7NtQU2G6ZepTdrXvnH+jQJh4MZ4uJSXIDlu
	kjgz+CX+z0Cicqbg==
X-Received: by 2002:a17:903:1c9:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f7722c9bdamr200056825ad.28.1798539327238;
        Tue, 29 Dec 2026 02:15:27 -0800 (PST)
X-Received: by 2002:a17:903:1c9:b0:2f1:767:6f76 with SMTP id d9443c01a7336-2f7722c9bdamr200056475ad.28.1798539326739;
        Tue, 29 Dec 2026 02:15:26 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm206219065ad.73.2026.12.29.02.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:15:26 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: [PATCH v2 0/2] usb: typec: Add wakeup support for pmic-typec
Date: Tue, 29 Dec 2026 15:45:19 +0530
Message-Id: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADeIM2sC/4WOyw6CMBREf4V0bUlbDQ9X/ochzaVcpSq09oESw
 r8L6N7NJCeZnJmJeHQaPTkmE3E4aK9Nv4DYJUS10F+R6mZhIpjIuOA5haaRL7hjtNJHa40L0nZ
 ayTBaVLTIGVcZ7EVZAlkc1uFFvzf/ufqyj/UNVVila6PVPhg3bgcGvvZ+W6L4szVwymgmWF3mH
 ODA+Ml4nz4jPJTpunQJUs3z/AHqqWfP4wAAAA==
X-Change-ID: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798539321; l=2031;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=Xr19oR9fv+i3fDyydss2ZlpLYqcZYIjZE0OFhIGFJEE=;
 b=YHqj/DAg5qEwllvmi3MiFCQvQqFnGwjBgGbkiIVhl3VMpIDYpVqmY1sWjLAX0vuNvyx4UlMvk
 DGOdA/15jPsAgubFEQYf91qB7g41PnhSLMyBTdRB2hQyUtmUJIWKdJb
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-GUID: GsM6-ANNGOYETmU_ErxHzLYaEPvb2aLD
X-Proofpoint-ORIG-GUID: GsM6-ANNGOYETmU_ErxHzLYaEPvb2aLD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX5mJrMwm/ZnIH
 JC+QDTkM5D/dPJDcK7NzkiOYv/Oppd34zIHtljPir+MH8QanQWnaWqQOgVrNp+FduCxw8ggpzUs
 bJAl++CzrNEA8h/MSeJTq9VJ4yAYtnercVDGtWLQ+RBpC2ryEYgkknmVv50stywkRvXhwgklkRy
 tbC0K1vb7LpZjly4sBW47TeofBD03o3ISHOw3eRvHHSERBoXHBW+7PvvAofyhIqllToV+62rR8h
 WX6D28A9QveeUDhhVX46qTd/Xa990Nyw4zKl6tbm+KFCv1xuptLBqzjIf9OUwrmiXdauCaNr7j+
 JPeIWijPiwtcqH3WxKbFA5V6gRXTXpPIgdE9IkCTBjNDG/NFc5JQqpvzwK33zAPMiVpcG9oqcS6
 7f1BDVAgH7a6/QMjHkIHqU8FMZuumMbqF2udqoXm3Zq50u49VfyiyBJwx+Al6E3885qDIhJfhZT
 7HJ4FKgdZLlMITF9Rzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MCBTYWx0ZWRfX4JEF++pTJPNO
 CpLt9Z4jO/q+e0xVuHSM8My0aEPh9DFkd1Cjbm6H/uQ+IkdXPGWxUCPVd0nAdgiEqwlLnSDCtTU
 BgsvSGKT2TbJYynOOOH7iVoD8TIPRrQ=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b33883f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=ag1SF4gXAAAA:8
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=5DQnSytGUZgGUODXr0oA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290040

This series adds support for waking the system from suspend (s2idle)
on USB Type-C VBUS and cable attach/detach events.

Currently, the Type-C port IRQs on Qualcomm PMICs (vbus-change,
cc-state-change, attach-detach, etc.) are requested but never marked
as wakeup sources, so connecting or disconnecting USB cannot wake the
system from suspend.

This series fixes that by adding a "wakeup-source" devicetree
property for the Type-C port binding, and wiring up
device_init_wakeup()/enable_irq_wake() in the pmic-typec driver so
the port IRQs act as wakeup sources when the property is present.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
Changes in v2:
- Dropped the dt change from this series, posted as a separate
  series as suggested by Krzysztof Kozlowski.
- Link to v1: https://patch.msgid.link/20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com

To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-usb@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Rakesh Kota (2):
      dt-bindings: usb: qcom,pmic-typec: document wakeup-source property
      usb: typec: qcom-pmic-typec: support waking system from USB events

 .../devicetree/bindings/usb/qcom,pmic-typec.yaml   |  5 ++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 5 files changed, 60 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a

Best regards,
--  
Rakesh Kota <rakesh.kota@oss.qualcomm.com>

