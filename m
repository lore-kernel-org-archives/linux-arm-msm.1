Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315839;
	b=slPbEUq+TsZPPFohB8cMpUHwEbGV/8s7sGfHJ/7lt5qHNWAbuRFC88ImS0IpnKOJvxqj
	 Qf0W95DzB9BLnkOun//RMraAd+geYDTLkzlnc1f+CYrz/w8eq0NNWgIV35eEkKt9UKTqH
	 7vRo/pscx4oq2V4gGHsihWkY+shJSQG1x9c3BHf5o48z/dAO+9SDVoKwQrl6M314JK8jV
	 bjb3aFM6CLs0qCFu9xsTgF9tY7iQPkwvJsd4HD3rY7bzcbmy7hgmeVMJIdlMFqz0TbLpS
	 6P8tBGETZKVtt5QDYQiJOjjaqxeVjbzWCJyqnXd5h9WF7ti9LNzh1E9cq3ULPa5MLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
	b=ZM/oLjZJv7cqaLJZ++/+P6DNe1dAR5RC6JmReqm9pSHKK8qqlv6k5RTM07hRu/qj/6QJ
	 2dnxyHfI3zi6A2mHLTPoQNAC2azp/UwIh4eyt0M38YckokPDXHdNmUlrIi135KnyR3Fui
	 7JNt8DkbsglMkGmJMdlgKAJaolw+dLhnt9uIrYX09RM4+z4WsKcj5FfX5NYhbMsVCvz+f
	 l80dBSTDtqc2Zfetf9MQeIBm2V4aq6s9Lh5vrML83MW3BnyjK5bzUcVI/7O8ET9nSUOi6
	 kOJzm9RD3Rp6wabH3jA7dUfijrVv5Vq1gYW+68xukDZKlWHapzDRR0LGh7RKu5MLhFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVy1eEcc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bcIgaK9C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABF6606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BABF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVy1eEcc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bcIgaK9C
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GLSu3333846
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:23:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=PLr6FWhm8qu84lPW5OzRrD
	LvwgEC36Lc2Fu4ptYQi8Q=; b=gVy1eEccGITXHx42fdRbGyKi4xPK4T//2MN3lG
	s3sQtL163FaZDx8AuiFVH5sYQRXErAsUKyl5ppCPcDbu9oqh9t429N4JljXljGYL
	Y3QxSwqPLrp1VlvWdKKiiW7RgoGMBK+kCG889IjewT0L27DJ7KP46TTG1a4IYjjd
	jamtdD9IKhfe/zaAIyO2I4elo3D34kNs/iAKKSi8IhMWTbQqsPVPZJY35DOjPGI7
	HSO6zyCn7JOQdaDfbaoZg0xlPvlrm9pnNmV97jlzbdmn8+1KN/CRe11YsO21tyM9
	iaYdTtmugW4CDlnK7suvJVOjxoxM1SCde+IGWChfnWMlDRlg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9fc5tv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:23:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so577789a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 22:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315836; x=1797920636; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
        b=bcIgaK9CNPEBFE4EPWeotaPlJt9H8mRvuuXDW8xNA4p/yY+Z1Jbu/qcLV3O7pYJcbW
         c2Eund2xcNia2hePy5gQIoY+qd5xW1JS72jscmwBcpvfO/EJsEQL12TJuLRsJrhcCxM3
         xvBF0uXpSXh5JYItemJXJfgux8vZb5h5m35TWPVBdAfRh7Orvo+t8wB3Pm0fa4LIYv/s
         Vvi97pqYovlgD0gjBN+SMdC01CoQl0V8s/6PAhQYDRlirXYyeXFBv5odLVOE0jr/MNti
         vOo4FY04FCpcnCfMT+r0NmWeYbgPS5sJZiwZljrc4GE6LIXNJzmnSxm1Onu7S5davawO
         DKYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315836; x=1797920636;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PLr6FWhm8qu84lPW5OzRrDLvwgEC36Lc2Fu4ptYQi8Q=;
        b=Ek/+FXygg1doBgAhhPPvdxOqyNCMaSgsYPYKwLuT97Xjs/EA0jLH6nCSb3ZA0hogeE
         g8YuPN7UZD2gu+Q9oM6uDtqQ9bcivzgVtKABKjYS6uJwGZBL7BhMhapoooVsl/DcTeFt
         lIbdEh3YUzRzd3AVHYkpllG4j0T6cJOuitWw/IxUPv0uelQomH5F0z+sxAv9HazXJdte
         vrkdzxdjlPhD1n/u+YGFRlzocR+tkUkQNdZX+unjMSgwXwXc2Y7dDY5ucqY4yT5N6Ges
         CTmNeoi4qvHuZP5VnOFstVnF/aoYGoesyfT5Jwc88HL1Bt5OfNUDbKfEZzhUcWYh/x9v
         kqiA==
X-Gm-Message-State: AB4q+uFJrzS3KzLL0FdVLxWXjRxWRPQpYzstjyW3WNfljHci4+D2kPFt
	TOoge3VuD8vK7dq8mef/u08EX5GXdsH5nWDopmB4/vQkg+wcRrg5veoXDM8T12r7JSAbeh9dw93
	6k7tubKkzDHYs33bYRSv/3SXOnw8QVW7w21htAX7l0i66oFmmPWXiVdFgfOwRdhmduwUNOKxpj3
	DU
X-Gm-Gg: AZFdTZeODUVhnt3z5wEiMuJZuRnyuXXu1iCdIFS9JWmJXXAZpcd2PGas0o89zdouuk3
	lglfWWfGdBV9jG4BGNWPaYxqAslnfSw/Y+I7FkJEhdWce8/8Kyw/stucVRwZHGYlsx5I/6o5Bcz
	d8Je1GYAvJyySGOVUaULwmNeAoi9sBa1RptR3PSZUb3vPxYDqZadhexPexHvp1xHlBV9cpPY48z
	y+pa7HzvPvb9FhDUXSwj2mavoAsATLDzfhm4B79Nb/eM8UPlBMnrag4LHYJKEkwFMDlGiHFh3/r
	PY/PPfc01CWr7VlwX80kh7hhLFpJQZDzudbm9Sd7ZPpXR1GTH0F1NqlMTQ2PWuoN9QjA7eazCLx
	EcvwODHD6NZJe9P5+F/Gbcx/m4ANn8iR7zF1Xbu8jw7DjAntbtZmJ+pR3VTZ9vtb3MHJNwxmIRz
	yFE28=
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr1261541a91.62.1797315836379;
        Mon, 14 Dec 2026 22:23:56 -0800 (PST)
X-Received: by 2002:a17:90b:28c4:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b9313751b5mr1261530a91.62.1797315835817;
        Mon, 14 Dec 2026 22:23:55 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:23:55 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v5 0/3] Enable Ethernet on Talos (QCS615)
Date: Tue, 15 Dec 2026 11:53:36 +0530
Message-Id: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOjcIGsC/y2PTY7CMBSDr1JlTUb5J2HFPRCq0uSFZkELSagYo
 d59Hu0sLdn+7A+pUDJUcuo+pMCSa54nFPrQkTD66QY0R9REMKGZ5ZI+QzVc99BG6kA4JbRJjku
 CgUeBlN9b2eWKevAV6FD8FMZvBUb62Oq/s8DzhbS223dvmO/33E5dVNxFY4XQx4jMZMJw9MKCE
 oPUkUFMykcmLflSxlzbXH63BwvfyraxXHCKuH4fTBdJGU1eKWecZtH6M/JDnsIPUsl1Xdc/+kC
 eYAwBAAA=
X-Change-ID: 20250813-qcs615_eth-9e294256f913
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=1901;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=qVscrbl4QZ+bGbUJT6Su4ooBmF06J3FXdn8oguR94YQ=;
 b=K2G6J/3JfJ00ZrMmKYPmnK4vlfoHL4r/ipiLKDCon2NvmEeY2jeYdvNslkX3kActPWB8n1osH
 EzsFNbiAIKeDgcarhHTeRO0mudfTQi0U3Y6nczmmM5p9mFOKax+e+0v
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX8msdE4R3/U0J
 L4JON04/FxfWS2xrNcsn4y+sBoVxRz+HxS8v+S8VLz9uLQqdxGEq+DcT+qMVr4dxpSRbCCb071O
 xs2c7BwCZeWZuAMicyEKBpqjq3FdWEgtN/lrNpcB4xNRLucN9yJLQTfcLIKvxfuwx2MSsnTA1MW
 VhREMhHPi/JDiilSgng7JJtDo7kC4Ihw9m/RyW/Pcmn2tYS3zRFKjC1tn6I8r5HAy+76+K0BdgC
 xXbfwiDOcgNN9DuOFBOUHLQShL4zD//Q/bsBo3/Z5WWo9ebhloAOXBoMA+OZKQtUzKfQTHRqPZS
 C9itQWlnIOj7OiXaNEKbEDlRr1jpyFBusNuvPfJ5+ApPqKO59SCCtubivSvwBxBlidpW3TrOD+P
 OH7mXPD1PH1AMZ9SOvpXB5wM1car0B7dIGk85lBuYNCF8zdZMcTwAZLGN5RTDRLR8yde3qx9mKN
 6KPikWxHx/Ta0hTfvtA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX1GR8o1Ri5gx1
 59Dm08Q8mBvqawRUsd9DS3oVMfWxHailnMe9byTtXM2lREjwYkRRib2str0MlRxK4BLO5fbrXHi
 DNreWz/SHWIXoEZxhpiSBzwFhCneplA=
X-Proofpoint-ORIG-GUID: Z_xpf-6eF62d77nN5x9iTRu2fhR4a_gB
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b20dcfd cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=xtxNgdcHervOl6XVkLYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Z_xpf-6eF62d77nN5x9iTRu2fhR4a_gB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

Hi,

This series revives and simplifies an old series to enable Ethernet on
Talos. Talos is capable of operating in proper RGMII-ID mode (with just
PHY-side delays). Therefore, the driver changes have been dropped and
only the DTS changes to enable it remain.

The bindings to document "qcs615-ethqos" are already present in the
Kernel tree.

An additional patch (patch 3) enables Ethernet on one more Talos
derivative board - the Talos EVK board (IQ-615 EVK). The first two
patches retain the original authorship.

Changes in v5:
 - Drop driver changes and just keep the DTS changes.
 - Changes made for sm6150.dtsi have been rebased to talos.dtsi, since
   the file was renamed after v4.
 - Moved the common pinctrl and MTL queue setup to talos.dtsi.
 - Tightened some commit messages, and formatting fixes (alphabetical
   ordering, property and property-names separated by a newline).
 - Use level-low PHY interrupt rather than edge-falling: Andrew.
 - Dropped Konrad's Reviewed-by tags since a lot of time has passed, and
   many things have changed.
 - Added an additional patch to enable ethernet on the Talos EVK board.
 - Link to v4: https://lore.kernel.org/all/20250819-qcs615_eth-v4-0-5050ed3402cb@oss.qualcomm.com/

---
Mohd Ayaan Anwar (1):
      arm64: dts: qcom: talos-evk: enable ethernet node

Yijie Yang (2):
      arm64: dts: qcom: talos: add ethernet controller
      arm64: dts: qcom: qcs615-ride: enable ethernet node

 arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 +++++++++++++++++
 arch/arm64/boot/dts/qcom/talos-evk.dts   | 43 ++++++++++++++++
 arch/arm64/boot/dts/qcom/talos.dtsi      | 88 ++++++++++++++++++++++++++++++++
 3 files changed, 179 insertions(+)
---
base-commit: d419d682257d813f6cb7a28e42b35d0edf4ad038
change-id: 20250813-qcs615_eth-9e294256f913

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

