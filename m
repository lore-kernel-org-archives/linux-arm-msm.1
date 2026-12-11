Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998604;
	b=lFrboObp9RMby6N1ODtX2yilAWU5t8F6gQu340fhbgBvkSS++d4AHn0bgxIDyOaTBHn2
	 1uegy2PQ43J+O4r/z311X4fzUr2hjvYR37EmD0dMGmDJIwPVBVZxcXVF5y4aefm/wYPAd
	 ePQZZm9S1MWoQxQgL/KCs8gFObgxdYd8ADhZJRHs42/Tkc8gDXMc+6/ey5u7sbTQyfYyO
	 QGsyo4lh0J0JLJ7RVjhenKcViAKjGrYwLmAe2QFzDXFO0Mm9LaavJZxCoXF0sUVoLud0t
	 fNoK+Y4P4XvYJFQiiIFkh0XIKrRMmxmiAMuWTn6lSJ+BKPStapca6kHxMdiCLxUO6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
	b=xkiK4iofUgQCjidoPk4qbaalpbJeFCs23P5TOApae0llenFn2oyAa3MrDLR49UE2Tj0C
	 qFbgGEdQ54HoKeTmDI08BM8KiNS7SEyy2SA8ipWglz17dn85e5ufBJV5VfyrCAgw+1Oy+
	 Yrsyso1rV62npSjozF50iEFYv09gs8DO8bct8r0N8G7aDg1Du0kUtNg5i8KT8iZSoeQEy
	 wB6MIH8tXQXs6ZEkdqgM3OAi5AUdmi615gt0Va3a1cbv5ndPD5iPxiNxHAh6wl8ERanX3
	 mT3i/bsfA7Xq9TIkpWAqrdCkQ5W0+1Tm8kdJhJzYM/0KO5O66yicc5Krwus9uVDIQCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKmrrcG6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJxVEGkG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0AC606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TKmrrcG6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJxVEGkG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pU7P3513016
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=; b=TKmrrcG6A2zpmiae
	ye92U1xJEssIl97pyvl3iM5b6zyjBdzU9q6gSI7pSrjD/olTizz0N9s9lyzS+Wlk
	vvIijONRTmReb7gnXQzIq+QbDHY53AgOhENZRfIGJcGJniC33/74rnIrN+U3f02C
	x4Ci1+tFp30Rshxo+3t3Qo0thpJtWMrMFeitVLIA/1KG9isSGtmVPZDedLY+XvBb
	NRsTioIaujLPPYzBzfv4YETaPaDixnZmDVdgGRugrPGIJinkh9rL5ftxnyiKaWby
	klz56BvJa4pIPZKE4zylm1CbJO02yDH/M42ApVBuT2upieJptlg3NtJOr9KOsFH0
	B029iw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbjva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:42 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db3623d63cso53457137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998602; x=1797603402; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=SJxVEGkG0l3WfznCTebFx7ZAzj04xwgcEYPtR1NkdwR7ITZX2oUutT2JDnITkJLoUK
         TKA1I2q8EoxFMmb71a4aMq4sk2gOne1sgyFJoJB+oCWix3qSweDF62faO2x2lpPR3A39
         w0YM2p/9yuuSJZ+ECYxlGIldTzKqUWxvgd6wU6xWE4pnGD7wCOYge92ZeN35vC7YRhCa
         30vfFXB07/Pl2RLbFqUopuxgPhBGltOel5Ew6YwkZBwreQ8nMVS1YfPtxkTtMrnFy5H+
         AP+sU7zbHB/f8r6WdUARIbOjvw5cjMg9VKkATPzu2HUQVgSNSVHzD2nrxk+KjPVuNIRM
         KgNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998602; x=1797603402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSv4AJWQx0ywCDz/+Uxkuq2rSON8kRn4u8wQVr/YEig=;
        b=wvV9/YpCDJwIAX8kCK9MFHj2M6ffU+TD+10AnxFYB1o4cKZxXh0HUfmBFYBFTQ1DWj
         zQfXEIlF3kwSvFiUyCkx9r6r/u925tZxVRFr/gRLHu34zU0vL2/R0GGOpxs1F/SE1VXZ
         ODzRyPaCqX9Pb88xcAlq7T2M+d72TVLU/DATfZt5AjzpcClAeqWE5s2zdzqcb0PH5PcJ
         mbqpf7N9QIxpualW71ulXraD3ynfWh/EtcCM/juGYZLZ47gF0pJVpUxnbxgPy/6OE5we
         Y/aejgWExTGwGDHnL0VAFnVfRGCdMQ5J8xMuE5wfTqFiEXmWHoHhOvYZMUr4syYmIhJD
         P0CQ==
X-Forwarded-Encrypted: i=1; AL+hErGpIgvJzQjbyGYC98vN1qH6D3xU2jfr1m9un8rRCvdwWZYv7A3m2/n5qd1mnJyjSM/zc/SCbFByR3QwFtur@vger.kernel.org
X-Gm-Message-State: AB4q+uHDmkYebM3lZDotSJ8iHHlqD4k2qVSuCPH2MDH2cQRsyOG+mpOP
	nwIZBNqMacl5QgyavmbuS8iQ7LZqaaBW6OiGcQ0rYz4hCo0nCIQCJ/NCxb/Y25EgmarRVimHjLr
	XomdPh9gW/2mhebFVdx3qF66adqRbaOsRfhN/zUikTA1GUEm2bZjR3VOjA4WZZgu/hUoU
X-Gm-Gg: AZFdTZc5hSRPqwmcTXteTyHgsCVpVJJKeY3hAC/As4fn5BNlB6EZYZgNPdtJxSlqeKU
	Sl0ATJrNFWA3V1MY84j5ohGUX2FxJ5tEkElPF4Svjzf/kwBHtzPZmmkH1G4bqQBYS/NsH7TiT+O
	6zybc6fD+x5zw4M6kELw8hwLdqyA1I/uulFeJVACKeYKkx57KDnStm8QT3UQqno6S9IdOMZjvrJ
	JvdcpC6tp62PNInA/8sU2SV6C2N1OwbKatQgYNy861cl66wqc8tgf+MX5ROFuxwvCwU13RcTosx
	0g+76pt5vp1WeIynk7pL3hFdHwEZO70fNCQvvrfDq/9Tm29H8U5J3bwclT/EZhtj7XxADo8pz5H
	ttWT8ndQdz6gpXhkJnpQ2Fgu6ZkLX2BZPvbocl9HoRf3WxHbwWKCJZ+/30nsoC7i6T5QjDmqIJM
	GDN2dHEZxnRzj/PLaO/jREE0MLKZ1RLG3MqheJrq5oEK+UOf3ZdvgB/hl4ekUHTu+ZiG5bJqTL2
	WCmmm7T+lO32DQ1ttx56o65p3GqVqKktiVgiU8=
X-Received: by 2002:a05:6102:dc6:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db732a5528mr2134956137.23.1796998602126;
        Fri, 11 Dec 2026 06:16:42 -0800 (PST)
X-Received: by 2002:a05:6102:dc6:b0:7db:1611:487f with SMTP id ada2fe7eead31-7db732a5528mr2134927137.23.1796998601607;
        Fri, 11 Dec 2026 06:16:41 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:16:36 +0100
Subject: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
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
Message-Id: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: ckAph8kpGpF0a4KxL39eZ1R10AwEG81Q
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c05ca cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: ckAph8kpGpF0a4KxL39eZ1R10AwEG81Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwd9Xb5PQGu2g
 ZILABwdXTuUmFdwk3q8fhW1J7QmaIDFJbj7yMgzYvN5lxeD5jPnNS3Xui9dviUh7N3My1js+0pM
 2d5PntpDj/omMIaoY3ej8Wyk4lzViNeymEl/a0JAonDOzHMDONoj18ep3uDF+sYz4EJficyQDDd
 J81XEV360odaGAHLFnc8J2yGbRsFE7PgxTl42cSeHJm2oIKO+iQUoOK3y+rwLV+Pwoybbs9jSMp
 Gf6dozRXfgJ4xFMIogV5FAHGIou9BrCxtzswjrFxg5pPuYMIEIAYgvONdeIsKF16sK1lnC1OvvT
 dwf3jcWL1lbp9BN1pxgy/GktrE4E1YTa4v3kDeZOLK1PWEYnAwQJEOEn95hMQZCCgUKEoEtYBk+
 5/L8OdyWgmU/6Ib5H5rG95tgIfKZK8jxnX85ibyn5NdVNlkcALcBk6MCltBifOrApjhkUGzqlbr
 ubEeznpKl2xeH/I7p6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5pBRN51SXmVv
 64gL8lYfT/J+tDKb3zSsTpbOdsnw3GeSHSyD0XTe0X/J21SpruSSbvULdi7bA7qpeWugs87CFD7
 SkQLQ8kiLlRuCesQkojs2QU6jSuLdA4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
 static void cci_remove(struct platform_device *pdev)
 {
 	struct cci *cci = platform_get_drvdata(pdev);
-	int i;
+	int i, ret;
+
+	/* Ensure the device is clocked before issuing the halt requests */
+	ret = pm_runtime_get_sync(cci->dev);
 
 	for (i = 0; i < cci->data->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
-			cci_halt(cci, i);
+			if (ret >= 0)
+				cci_halt(cci, i);
 		}
 	}
+
+	pm_runtime_put_sync(cci->dev);
 }
 
 static const struct cci_data cci_v1_data = {

-- 
2.34.1

