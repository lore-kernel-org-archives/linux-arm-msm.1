Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015351;
	b=BVT+e2SO8HC3xClzHRClfy80Shzups6Hll7hke8GOuOUqi0crflAvfvQS/40FYN82ECk
	 QlLiE3hgNjUPG/vZpJ1u+TjSut+B1AMLuShpksfYFaSKdJO3gZ6/PYpLhFR4oFKTXK2Jd
	 eeujdsbFMifQtGOZ1s+0bmwRY4PNwsSk3fvQLhjYXFHeQQkg3LgZcr7nKZxqh8U0iAAs2
	 4QUNjkKOl6j5SyHVvLZpnXtTmmxW0ZCiZxf92LSYzDxkhrVG94ceKGVhM8J1hkzwwKcyz
	 w1MaHZaN/pkWgtgYs1bPtsHpcmkVuo3PpkH7ERCHtFcUNRqerSBS88Ox02HxzH0gwRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
	b=TNScKUYqx4RJ5uP+9RGP/YnBFNrKW/PleimTK93oBoJO9RMbslsedKMDsm4yOc3iYVQM
	 4b8Te5TV3ZZP0sqdme6Q7v6BCPPso/CnSq22YU0osA2zWQ87dVEAsksRW0W65avn5plMv
	 YkYam2ExbaeVJn4hYfNUL0BUsqZofjPOqO6+qHVsE7LcmVRpXXIBsVtcYmrcCRRYwIMB5
	 K6qM0Hh/mQK9CtRvJlwVWjVeDlKwmkxTF9HY50QMWYEMW4DUcs7gO3ef0zmGw0gxNkBOb
	 svklXsoIyAHj6dbhV7eolwWXKKeI8CeJuuSDF7Xrf0CS5HLvgkJwhI57rxL3WyP5MzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFCD606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFCD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pBQY2160337
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=; b=KTxnaga9Dhb3Lmt+
	/ChGg5s7i4PL4X/LsDoH1kM0M6MPxuAhmhyZau+cP512mRIlPj+Ovt2XKNGvgv81
	NX/h7aeJFBITynkfm3UGWQ6UKjRpTbbDKUjnJgEOSVxqaI2P8n+/5FXysXc7uHES
	ZegNtMmV/kClVs7wHWHKNkeJ8trU09EnHFfB9j/s4GNAyGCnxjTxNCvZoXwdlbaP
	tDW5gQtvPA6B09pi6YmTSbz1F98QuVjFmCrZjYgfNKe2d4kD1xQLkv6HzjlvJcWV
	xnanOnxziG+ZKpw402IJPjN/vjhsIlDUfmQZfL3pjjCtgqlNgd5pBAxWapmpksYm
	U59jNg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9st891e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa4640fc1so205017eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015348; x=1798620148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=eDeG9zqk/jvgnBe8zbWBL0rv/0alhGVmN3DpBvtx6yA3bnyU7XWSf3xz1zqpHAeU/J
         XiEoHThM+O3LUwCMZPCDhaPfgLeme+uJ/+bhkr4D7+S728awYn2nm4x8HHhw49LqmXc1
         XPRptY4G0U3FZXVn/nmRaG5j6fAKVxhKG7OB9OhTA+wJJkS2QT66XDvScVtvbXNDIRyv
         q/JoFdgLb9677IhLkwhyyKY4lXMhg8DPGXDnI6xBiEzW2mVsuOGPOzse7VYRauHoy1UI
         1ditEgJz5NE5jRW2bHm0esnDqsbupCWSq/cFVce6ly2nPYQ7ORh0Nr8IApvkMm16jgKp
         M1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015348; x=1798620148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=UxxPRGpq77ji2L2vD/Q40PVKu6a0an0qX13G4rBZGLtAPmq/v34+A4kqHGfCeYFRKF
         BP/kLiDQDR9v1OWj1eQh9N1o7yQ5+/SW3BQr04cEuKtw870t0KLVIZYPH8RebDEHJYgQ
         c95Waqmvn7WShi+PJbSD7tT4EXDxYBt/x429OEHolaYAO/h0AK25I6g8Luzad03C743Q
         ApaB3OqbUWc15ZePRd+IDE3C24r9VS3xi6BJzC+sU2u+Qp02FiQzkIhmaMJFxcLc7m+g
         Axgbpwmj6M0F2ErWb4z02S9dHooH1VUk2EJnTyBhmGcWUveiqR9ka60k5d5uKCD5zRc2
         OgaA==
X-Gm-Message-State: AB4q+uEW5Nvttbn3J3S0+xUcDn7B0EoOATBcWs59psPi+PsdWrz7x1+L
	kipOKvjvJ2qwknUkTFBc5ytSmTUGW2TiyuXQuogH1jmehyzBvtu8avJXhWFvr6ZGm4FqNoau3Bf
	YWI87nE4Ow4AxkTF3r0Wlt9fYcCBRKSlKHu3R0WGNT8NYpedvRkVh1SDRCuWIsI46I4Ox
X-Gm-Gg: AZFdTZdY3qZeI8c8sIW9LdFaXfG9jEQLFqVVcVRIzLbEyBDFPuAhQapqlcYgQ5WQ4/X
	UZnaDwzz9taDtVwUjzxtvOoM6FpmsZxeRU6M5ySIxIIjfEeV4jGXLyDNxD6vGwEwB82iKi3Iid+
	0QBumxTlXRWdphFUL5NIr2+SPXy7l0ptjHTFjBCa44uGcgU6yKHPdxueSYAVuBUAqWMEpLfMpLE
	MCnHHpE0B09eP2tVoir9EiFyjHTymNg/kXt1hYDPsqbf3nVzbuZnFPA/jMk/qBUtKzWqAyEIde9
	2z2ap9UVShvOZicsHLQgP2XabtMMDsWvL3I52RcvdVIpNf1We8yP4mvYPf87xn1kA/3HkRD893u
	U+m+sYz8bWu5W9lW0rkF800+rRLD83lfE933+MtrDSJkHCSpsxmBcl3p28pXnD5tx2Th3xzWH8a
	csSZyQFLA=
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775514eec.2.1798015347964;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775474eec.2.1798015347450;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:58 +0530
Subject: [PATCH v2 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX5J4hIAS5d8ti
 pcpUtpfgbOResoOre62P5tQC82z6mWnPJIwOzacX714LzPdoc1KM3R+8lpO7VEP3zl/jKXsWKK6
 Cl3IdaFHenX5Or1vKe+/UVhNawLuero=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX4NoN25gTXO+U
 5Y4EKxFZgfOX0wdZHRaMS4bin0h2ZfshOAI3HUiJPdewjVuIht/8+gjGMzSi3UbxhI9buG2ZVuz
 p0b8yctaWrWM2G8Tp9I6Mw+A3Orw+EOT/EACBQe67aAn5Od6c767myMVBtmhJ7HI7roii3X6lCX
 dQKKQg5WSDpbCIO+8X4emdywxw3aEFBzrx8DlQCVHZKyAwWfL3/cCwEb0GIggeAmetWJ+dgGmyD
 DbAsWLYsM8uslCzGKfy5MDfOaOIkfw5N68r22NSPeyavw/MBbc5EluSXqkXoeGIk5UWy5JTdyHm
 ADFk9Cvs0WYeEHpL2L0TueOApW9UGX/nL7vBBov3SPF97ulbFxlJ1Ao/poVoqT3ryXd18Q6sYGH
 XgkR7M3JUYmzP7EvxS83zGE1sopN5LcNsHRITS/3Sl3trS8joDl9bXTB7mqSF2KsKKZoDgOBtWP
 95kCmDZp5pftFu94tAQ==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2b8974 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: frvzKLUmqssgxxWl6k8Pzlo8SQQA4cR6
X-Proofpoint-GUID: frvzKLUmqssgxxWl6k8Pzlo8SQQA4cR6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index c0361dc0d960..24d166a4579c 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2986,6 +2986,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

