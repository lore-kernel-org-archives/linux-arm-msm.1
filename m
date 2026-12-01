Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134282;
	b=HEF/XJt+iRQdgNP6JIEuezBfHS91UqLNArEMW0FGTCFmk7vAmLkLCcc7680uwWgN98Dd
	 LZkapLXivUvIaXCfRm3Fm7Ja2d2CXPjZlBdzYc2+9uRbRqb2gQ2zD4kze5tyg/DUhA7WU
	 wIOSMMntuEs7audCYG111jXUQ83aaicHut9+TrCqjoVUrbWcPhBBvZRukzoAWlnI0Zwzb
	 x7JhyWX0sLgsuVwqalKAKn7ZOtxH5ky0RsExn/+7PVEtE1XOAdwRahmKgLsWV1lYkZh5M
	 6PDRYSvQ87ZZLquQjWb2kTW27vLTHhBvhqKsV941HwHylbkpydfDSmRsBQlyeD3lDTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9utOgscl9rAxBvyvX1thLdWrYflRbA80eVxN3GASmSM=;
	b=w+KhdEmWvkv1RwPDGgZqVa8Lq9pmqywQ3e0Gf1KeHqWnTtPxVcc85MP3QrS/KxuxxP+O
	 Jij2XwsJMFoTbjesZqESHTAMRT1XDx8kbmKSNKh+T5PHuHrZh1eInIKE6hxIE58YEI7ed
	 MPE03VOq/DRhjBn5Mx8rG70XgQ/MT/HrKabO1/lQ545O6UWFs9OfqUpoyTrDlpoSsIofq
	 3eZ+RkcuDiEhIqCxLXdLD9OAmVYOaBkJLcB/QICD6CxIFmp6Uu1xh3wU3Nj7GTvXHiLP1
	 6zEF0a9Aw5eCVS+0PKmzHYm5Ck9qkCdckqMqvpcUkGZSnZaktC5tw4WLCbXYnMfMuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C1xfPEyW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgtL9d3D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65FE606A681
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65FE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C1xfPEyW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgtL9d3D
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1eYG2655537
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:11:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9utOgscl9rAxBvyvX1thLd
	WrYflRbA80eVxN3GASmSM=; b=C1xfPEyWycIAOHuo2SMOfgFsIe6kLEjAL2Dk56
	MeeUfPnguqwSwQEY0+VTgc9oxub+01MSrcnz4hJ6DHFbKFBr3knVXDAzSsMWCM8i
	VxoiNtw/5KwNAT9BCFaAdLsFI1T9KUo3/VRXd+BNZOJ53Ufw6gi8FOBa5BMM3n4T
	v9B8kmlgXXeRZJ+ZVoJxfrEeenD79vp1hkrvYPFgiYhT0mIcGW1X+WP3WLVvuc4J
	fr9M1/EakwwKQqaKX6Vf0v+Q+YtJVvjAD2FOAQKqIJIefovHo74lEMlFQ78atSEr
	Ghk1eYyQpvLLYvScAGrKw0UBDZ6tD5QI1Qop8UzY0XXUNwCQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62pfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:11:20 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so7199088a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796134270; x=1796739070; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9utOgscl9rAxBvyvX1thLdWrYflRbA80eVxN3GASmSM=;
        b=dgtL9d3Dycus+WHbcspAr41c8yPL5AzV/Rozfy6VEiLmetmZaF/1rOAYJn+lBGzFow
         blmV1EzyHaV0yqOT/J49YXR0jfvMQwuLvwn2x3qYzUUVO8b2hl7eRp8dpM1Dpy3XKYv0
         XKGwuhP3HQnD5zpdU/X6NuXB3/YKEOAfuKEyFXWadoY2Jdam6wP2Xn13Xt7Dz399OIxy
         jdFvBRtY45ubP1HLHQLwN4xTJRS6eyFb3hD24OekJaUMXitItKNGfyqajBSI7WHDBowE
         zoWMHoDSJ1rJ8z6GhFO2lASnXzmAd8VFTAoqcFMmV/kXM0DoMK3kFMwYZJ2la4NT+f8N
         SY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134270; x=1796739070;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9utOgscl9rAxBvyvX1thLdWrYflRbA80eVxN3GASmSM=;
        b=Oe8LmeZI+Ys8PQdoy45v4vUxF06x4I7rjGZ8WX1v8lEKxWxDtjKOX0VSjsKZrAcQ5s
         PrzcpUpjwmHwhOTlBA2VY4+5FfhWWQ+GYDu9I9inDhERXeTj+yZGlzpq80r6D+r13EZG
         sBLut1fG2Qc92yw3oNKAcHWmgbIf5eoNFfJSsYYjTpOQ1MUl1L4mg+FJ9JfCZb1CFlK8
         gOrRjSqqT1Nclx3jIzXypn1SQbmvz6D+BrI7XaENKK94Y91tWw3L0ydh/ox+FHjaAxou
         F5TI8wcSkidgs2sa1LojvFEm6JKe9hVLtDvc+bDvHDIBdbILigyJEQBQr/f9LzHYfwI3
         Fauw==
X-Forwarded-Encrypted: i=1; AL+hErGwETS8xCQVcvcXLikh8n4OMsnXKKYpzEpd0+jKIXQn/a3Bt1WCzbeq/5aR1C2ajZMYniDEL2xUBG7q/1Lr@vger.kernel.org
X-Gm-Message-State: APuU4Z9t+DkSZQnhw0gxbsP98/hI73g0QjLySNDFWbMllJvFMir0UIBC
	W2xDIKS05GC6DfspoH4+ANLpZ359i7PNO+uLWJK3Fh4G3OF8lS0Yn2zZLrMe7lDtu/1D9zlK2Tn
	sDU0wTXC1gSoAAKI2cLF/oGxZcvqLTMIoViERf5aq1ctJ3w0cWCMIYSK4tkPico7Yy1yH
X-Gm-Gg: AZFdTZd5x6oQXYGv9cE7nxvduAZxWrYn3Pv7YbpIWcsGzcr51ubr5f4Q9UTNvq+xnY8
	pxLgQgy1C0SLqc1V5d7oq0FeQCEzjb2CNyPawrjND7VdjG16MFAI/zoREsRDTRK4GFqIkZDqeRG
	C3xcD1p2dz/bjVdHwg34LOTTlGlsMEK3APUokAWJMk0AXxEf2AAAxM6HF4x+dD7LhSfRUuQMVrU
	WVYKGKAV7oG/z34QTfvlba84BaH5vThKO+FewUVRPY1viriApE2S0h1GBLxwPvWUy8+iDqWIroB
	eT1TLPk22mrgJVnXMf6PykeDQk1suSSCwChtsuygnXdm0n8d1oJ/Or8i98MIAct7KPz3y51LChz
	aJ57TlR9felTrj+L5m7BqffaStJ+W0hLdgvvx6nNeUyxis2vFL1thCSbG6uVttkBhf7FvgO1hfM
	qOwk0ENjjRNA==
X-Received: by 2002:a05:6a20:2446:b0:3dd:85aa:452a with SMTP id adf61e73a8af0-4014b5659d7mr43157335637.37.1796134269809;
        Tue, 01 Dec 2026 06:11:09 -0800 (PST)
X-Received: by 2002:a05:6a20:2446:b0:3dd:85aa:452a with SMTP id adf61e73a8af0-4014b5659d7mr43157304637.37.1796134269324;
        Tue, 01 Dec 2026 06:11:09 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0100ccsm20026748a12.17.2026.12.01.06.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:11:08 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 19:41:00 +0530
Subject: [PATCH] soc: qcom: geni-se: Silence firmware load warnings during
 probe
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
Message-Id: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHPVDmsC/yWNyw6CMBBFf4XM2knaBknwV4yLPgYcgy2ZESEh/
 LtVV/eezTk7KAmTwqXZQejNyiVXsKcG4t3nkZBTZXDGdda6FpUnypFwYHmuXgin4hPWlzmPimm
 RujhLCYTOnG3X921MJkA1zkIDb7/a9fZnXcKD4uubgOP4AJX0fU+PAAAA
X-Change-ID: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796134266; l=1682;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=G/xBUKXJMT9+1ASONx5YWiEtehN5p2XhHU6Mhhxbig8=;
 b=/o3IyP9g9S0MzZsxYz7W/G9nVmS0gOZSIAJEj0GEut6AzYIOOjj3kSmOK2UEkoTCdgk+2U7TQ
 aua4eVGflPBAWFtDt52fMZSxYXXkqCx4TUShImVHA/8/PGJRLkC+1mL
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX1QHAoj/ucVIG
 SIB/KKHs56uPaN6CHuBqsLSufWAwcyIidElvDqKlN7EXZVtGYlUduSbNhuoxlStO30VXLocEizw
 2PZc7QiWC6sCPqmUyNdztduN7eAvlbo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NiBTYWx0ZWRfX4Wj+RdK7KM0S
 snotfDksaZCw6N7VP+kGEbJkirYLUY7hfbISpsmAFHLMWHARua5ptn1Pqc/wROF5FX/vlHovs9c
 +zUI8ZWXm+mh3Od4WIrrtR5zk+hHXF87TmWdYp8iwhVGvBXzYS2/l7Em5gXvLAv20SF6jfzaKqa
 xJO43UQI6xhMYKA3m0QsDUre+qd3FAKhNfbXxfrXNLOIZYo0DnZcac3F8mBDuTxCcBmCOM6aLUD
 1TRjZnDmApCbTB8ALhX4w+4D0x92ZIQxLZJUUbu5nPtV9TXrJgralhvreSflpIH6FmLKR0a0I8i
 jLfgQl3WM5XiNuUhfMqv+eCphDepEgwLY1d5vQsrJX2JJ/3WQeu6nkavvNw+ENsV6HfJ9GqbZe4
 rJ6s9MTnSf5GcEgjrjVxtK+sgT0/8jIDM8S/RJr9V/7vsj0yJolXhvjTPevyuBV1RR3Pi6atlAr
 44vl7uZS4/CfVNrjRXw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ed588 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_i-Ie95Iu8J9OoZ5McMA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: kbXEl_eCCF6WAnch68iBLkxRpCVn9X5Z
X-Proofpoint-GUID: kbXEl_eCCF6WAnch68iBLkxRpCVn9X5Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1011 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010056

GENI serial engines are deferred when their firmware is not yet available.
Each probe attempt currently emits a firmware-loader warning for the
expected -ENOENT result, resulting in repeated messages while the
firmware becomes available.

Use firmware_request_nowarn() to suppress those loader warnings. A
missing firmware image still returns -EPROBE_DEFER and deferred probing
retries the device.

Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index ee519108c107..5257ff7d7918 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1599,10 +1599,11 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
 	if (protocol == GENI_SE_UART)
 		mode = GENI_SE_FIFO;
 
-	ret = request_firmware(&fw, fw_name, se->dev);
+	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
 	if (ret) {
 		if (ret == -ENOENT)
-			return -EPROBE_DEFER;
+			return dev_err_probe(se->dev, -EPROBE_DEFER,
+					     "Firmware '%s' is not available\n", fw_name);
 
 		dev_err(se->dev, "Failed to request firmware '%s' for protocol %d: ret: %d\n",
 			fw_name, protocol, ret);

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

