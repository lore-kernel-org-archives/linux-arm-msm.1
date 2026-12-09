Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828936;
	b=Ck2F02c0bELl/qfu00Y8hCY/s0lH+1FIbeT4GkZ+4afFWcvwqDDcbDB4LoYfCnsqrRaZ
	 D+ZZM++KsKW4YwuOVairIzx9fh1sZNWMZTDBZieHSbZ3FWN/UFRvjPRFfcEzIjSvZiV2P
	 0t7l/HTpr7a2bw7CBgPJfLMOD5jU6LG0I08/H4ZvCETKZ5PW9qlWbp8B7xSGOzUkFifvZ
	 94KKjhhZOccUNN6ctVeZbqM7SQZ867BgeYX9+FtJeNm3V11FMzifKnrZMOVoaytbj/zQi
	 WOGZ2d2MbunH7Bqm1HPP+dpOD8MuUPCyj0s8Lbv6VqxtrWw35hSMi4BYm1BxFsQbmMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
	b=FENEqnkhvs1OiSTpkRUNgEWWmEKnMcMZK+II/GECF8RH4jYwtdTWG/G+mhI9qLCOddqS
	 tPXbfKRsUAahV02Y5X4Lk33Ee6GTLE9VGPDNb50kSIgSZ7BAs1t1ZYGv31B59hrQ+R693
	 MeznwN4ZUQYrYZ9IeSwktmbw/DP12TySZ6sglOAUmnuXzJqGugiS8+ZGw49MROwHj3xu0
	 4h2rrEX3UQeJ2ymIA9Mr7oxeC2imfghhoq1lZxS5j4yT+ZLpuUxbeC2iTuWczD9W3bbfv
	 2jGVGS7FJ4ZzNPt88aykiDfk6UoBtcbobWKg6JXgShGKt47iZvRHJ3RvuD+jUKZK1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmfyiUEm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JASr2DIB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578FE606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kmfyiUEm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JASr2DIB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkId2234392
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 15:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=; b=kmfyiUEmbQcTHX6Y
	OthA95g5FIgo0mb1o0EOTKO6Tr3xng1RgEvJPR2AgEgoIFeiIoyvkkVUcKPG41Ou
	yirAoZMkANKMHxr9+mM87bs1+FOZL72mV6Ge0L+vxGLOlDSJsTr0ddwjyBU6sOEr
	PPDTS2mQZcSAILUastT/AOmj3UUJ72Xzn+F5+AsTsVXTlyMxprS7YTZSnlB11hxQ
	6TgvAEHRjThMzMobwOB1tI8Q0GGJLDw9UAuPbTozOzTKxl7mz3enMGoDakCUgueQ
	QCOZpxVSfAvsZFE4zEXKFH5imjoYFgY4RUjskZaKNh48BpHrGpkQzHqgs1lsGdx9
	xy9PxA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjxs9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:08:55 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67e653b3a70so1112820d50.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828935; x=1797433735; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
        b=JASr2DIBPwk7xO6Rswn8OqKCQAppphbLH0la+cgOLm2voBtYGPfPaujUsQbwAvM1GY
         2sOdVrVJ1ioi3vZJrtWBSnlbrcz4ExB/O87VDfGEMsPj9zqbZxCs5ei0D7ZNSrPXlzx7
         4xV71TO5h8hNsCumoENXmzga0QIYZhF0MqUew6aBvzM0C0GNkX2bvJRNjpIa5nHEME0k
         tqJVZ4KJHLjLOiO/2rWb7uuXQyokvECFAiPTgsqCgoJEWylnPAJTmfgtdymEMkP/QZ/I
         bTbNTdwWRmBy2LFSzcsO3OzxLyTcSL973eklzNzVISpXTZWprrl/sdugiHmUUg1a9HwK
         Wm2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828935; x=1797433735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xleaaq6Z4X6yUQYBshyPNV3wIbHOcBAae2aEzTlprKg=;
        b=pofQo1WMECNmgKz7JMtpx9wV8F9OoLB8yRv1Rl3xIpAlMkdKBa0bOnAEgx3yiSIJve
         OwOayk1m+lbCw1tdXvz9sr0nNosklNFHdp6TAoX/bJ7HAX87S+aL1dFqEI6jZXSVeNMI
         vxY2Gy5KhAn3Jq3aJ4eoeiHZefZXpa7fpDqdrJuaJAG4aDJLE4nbrEiyRyd0EJgchFMu
         OECAaHEPCPMY7Avp3YTJwoWCOw5imWNCwsZSCBN77C9Joxw25rW7bPGdNiOrOSS0OXm7
         DUDI3MgWLg2nu+2VYPXjpbtGXfCrZfw15CwYrmT8mNQS11E6i6GpfgEEvO53bsA1uOCr
         fm1Q==
X-Forwarded-Encrypted: i=1; AL+hErEznJdQt/YHQru0Rk7i+eWvdDDYqIDz1i9d8p6jwF3ZB1iQe2mOEH16drpSHMhWL1coVfbnaeBc5qw5Ogue@vger.kernel.org
X-Gm-Message-State: APuU4Z8xNy62E5F4u6AHnAQPqp2CZtqUE2LCd9ikTdQQDTs64MNm9P0e
	8RgUUOPjhVasO+NWX081DUlRrb3DbvpQi24poT5XogN/vsLZt1FMODlRF+DZZLdi9GRraDNX4ua
	vK3nVtAJ7jUcV8Pt16RMbF4/TGArtSZ+Bu1+QFn9IZi+qyoDQGXU4YPTZ0RfVMpZHtLTq
X-Gm-Gg: AZFdTZcHju48e6OJMqIT7c7hlEyC8Bagp6gsRr7whQ3TqR8n6QKR6X84k8WRTntsweF
	u72h1f8DT7epsMVcsmDFYAV02yrCHqkZ/aZgGCqYm0Di0/038MTB1xfdZuA175u9LrqjOeGx20Q
	n7ydKZHNl1D763I6HPSHkjWnT4yAz9TcFvTVRwKMUo3x5PT7vA/xlC0bR8isc7Vf7FxiAtvJoJ/
	842oEvIyKNgCaSmvMdH1uyzGfTc/jqZNZL91/N3kBNuf3uCDpwBZ7C4ozGFvvy7E9bsKfRGYRGQ
	Nr9mqHjwM49c6QXyWyVdOlDFMA5ABvmmAqR85kMyw8A8e5DPr5myEhzP5N5YcBLNC+nmUR/csJh
	m5ZpshIBLqOFDHvYEpJBs2a+uND0JCGSKuVT3u9M85FmNPhEa1MPSOjZJ6vZ7R+mefIgp+L1zQ8
	dCUlvEb9Y/dszPRBTpeR4311SzHTWF0tR0lZOjcT4rAaYwbGZRZEt8iyUmyjqNgaU=
X-Received: by 2002:a05:690e:e82:b0:67d:ac2c:3ffb with SMTP id 956f58d0204a3-6802db242f8mr1283993d50.96.1796828934632;
        Wed, 09 Dec 2026 07:08:54 -0800 (PST)
X-Received: by 2002:a05:690e:e82:b0:67d:ac2c:3ffb with SMTP id 956f58d0204a3-6802db242f8mr1283955d50.96.1796828933996;
        Wed, 09 Dec 2026 07:08:53 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:08:49 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:33 +0100
Subject: [PATCH v25 01/11] dmaengine: qcom: bam_dma: Extend the driver's
 device match data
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-1-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4322;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=H2PdRnWK9XUkAwZ9LD4RzCxCUNTWA6733a5CwvYMmRA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW78IXASweGoE5QvbFrl6CGO0PAZrepevxVu0
 3jtV0mSq/aJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w8TGEACe1EXSdTHM3lJfNjeAkR1L+ACETAJHO4sX5bTk3uTA+Frb9YU1Aq9BpxbrUqcMkiXz8mP
 lnV8e5ghdaQ7fzY3FxW5keZ7DNhRNc6qNAqLwPqfhxyaouSYwzadmfBSJ36gaVUQ8uI9b8YgiHy
 e8t2tBXGb31/beck78NSA1Mk6+ledVKj5GzyqtrCQnuMUWYQj711YveAb9O1i/zt7+Xi3hvHCGR
 QKuwox4ZUnBjF20GU7oHKFvKgUMQ6Viy8MFv2haabS4LXcvog5Iz7w8jxvfWABEbZbSNDnZhOna
 yHPMytyhZlkY9gKjKIgOCS2Gy9p14ydjB9xLXIGc4/11MPyIQaQKHcdjIItmfQswGnFBa0Avn9o
 BODWo86vnFdzQCcPv3dQU3Cl2PfN48KA7SoAZVJNbPAGyj2E/XtXmGWhpevCr2e4zs8FDm4TX/z
 71EeoBBXWIfRXSM3BZ/39vMGl0L3fo37dNttl8jId+/u1bEQeYR++HPMm2Jzpfcl5nlbDxUtQo5
 Mf9JcV+CtsHQZhYLvyYDeMKKQ81VNiyID95yamRAOCmLev4vIkaGHH0Rvc2kX5GOQevxy+/0t77
 CGoR8RrFeoZx48+QIhD8yGewmFH3lz5xzC6Pe5FUO3K+S2hYdsXEe2Zh+pEJIWOLC3zHgjKG0UG
 UDyDZY5/FYXbJug==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: uDhYsFaqGmKY6iQDs77s6M2LblugGHwn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX/vb0DYXLgPC1
 Qz5CruYa8IRNBXfsBpwBZ7Oo7NVhwe1b2DYjyK9f2KjPoCoMgx2pioDbavRN2RXv3mrBXnxyKMS
 nHZnI9j7Jio2GklcOrQDW9bBZwtCV84=
X-Proofpoint-GUID: uDhYsFaqGmKY6iQDs77s6M2LblugGHwn
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b196f07 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=ioP1PY9e4_dTeLeN8ycA:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXwjdSVe+1KQcz
 xs0LPxbbdeRvmFpkIjXLzX0uRaZWgAH0/JYBd57+imm1XvRqXF8OW+g/HVlY0Pof2/O/qWl44MX
 DIFILNz5JKr0y2H+NLpQiiB41t5fr5NxiOXRoOmlypuw4XmOG+hTQjhobufRBUCjTcGS/S/2DjT
 /0lWXYBIRplRdx5/dCQcvjTaaunFSA71Uz7LF8NQ5J+AABfL7tXL8EsZFcOSzPBe/NBS7T06XSy
 hSkA52DD/WpPEFVr/sJwYq7TaY0/z16aSiuNw7pbcsA3UirCg6n66i43ZvBZsRQnx2KQdzDHLtT
 qTaOzxouwZsz8LRbUrHKphi9+0riM+3TKRwqYUyrcQ7taz3aFXWphYovp17XB3r3Mbh/QDaC4fA
 1QRrAkl6/hcoeJTT7RyFDMzsG9nooCOsZtUp9sUECZ9D2Kt7yz7GPx3Eq4LZ/890ysfz2H0nksU
 yB29xLgdXOdwaRhtHYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

In preparation for supporting the pipe locking feature flag, extend the
amount of information we can carry in device match data: create a
separate structure and make the register information one of its fields.
This way, in subsequent patches, it will be just a matter of adding a
new field to the device data.

Reviewed-by: Dmitry Baryshkov <lumag@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index 823b92099bcca95170d260602a4d84938c2701c2..5f213cfeb036c505f6826ff36bd9cf0d7215d4de 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -112,6 +112,10 @@ struct reg_offset_data {
 	unsigned int pipe_mult, evnt_mult, ee_mult;
 };
 
+struct bam_device_data {
+	const struct reg_offset_data *reg_info;
+};
+
 static const struct reg_offset_data bam_v1_3_reg_info[] = {
 	[BAM_CTRL]		= { 0x0F80, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x0F84, 0x00, 0x00, 0x00 },
@@ -141,6 +145,10 @@ static const struct reg_offset_data bam_v1_3_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x1020, 0x00, 0x40, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_3_data = {
+	.reg_info = bam_v1_3_reg_info,
+};
+
 static const struct reg_offset_data bam_v1_4_reg_info[] = {
 	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x0004, 0x00, 0x00, 0x00 },
@@ -170,6 +178,10 @@ static const struct reg_offset_data bam_v1_4_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x1820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_4_data = {
+	.reg_info = bam_v1_4_reg_info,
+};
+
 static const struct reg_offset_data bam_v1_7_reg_info[] = {
 	[BAM_CTRL]		= { 0x00000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x01000, 0x00, 0x00, 0x00 },
@@ -199,6 +211,10 @@ static const struct reg_offset_data bam_v1_7_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0x13820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v1_7_data = {
+	.reg_info = bam_v1_7_reg_info,
+};
+
 static const struct reg_offset_data bam_v2_0_reg_info[] = {
 	[BAM_CTRL]		= { 0x0000, 0x00, 0x00, 0x00 },
 	[BAM_REVISION]		= { 0x1000, 0x00, 0x00, 0x00 },
@@ -228,6 +244,10 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 	[BAM_P_FIFO_SIZES]	= { 0xC820, 0x00, 0x1000, 0x00 },
 };
 
+static const struct bam_device_data bam_v2_0_data = {
+	.reg_info = bam_v2_0_reg_info,
+};
+
 /* BAM CTRL */
 #define BAM_SW_RST			BIT(0)
 #define BAM_EN				BIT(1)
@@ -421,7 +441,7 @@ struct bam_device {
 	bool powered_remotely;
 	u32 active_channels;
 
-	const struct reg_offset_data *layout;
+	const struct bam_device_data *dev_data;
 
 	struct clk *bamclk;
 	int irq;
@@ -439,7 +459,7 @@ struct bam_device {
 static inline void __iomem *bam_addr(struct bam_device *bdev, u32 pipe,
 		enum bam_reg reg)
 {
-	const struct reg_offset_data r = bdev->layout[reg];
+	const struct reg_offset_data r = bdev->dev_data->reg_info[reg];
 
 	return bdev->regs + r.base_offset +
 		r.pipe_mult * pipe +
@@ -1234,10 +1254,10 @@ static void bam_channel_init(struct bam_device *bdev, struct bam_chan *bchan,
 }
 
 static const struct of_device_id bam_of_match[] = {
-	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_reg_info },
-	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_reg_info },
-	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_reg_info },
-	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_reg_info },
+	{ .compatible = "qcom,bam-v1.3.0", .data = &bam_v1_3_data },
+	{ .compatible = "qcom,bam-v1.4.0", .data = &bam_v1_4_data },
+	{ .compatible = "qcom,bam-v1.7.0", .data = &bam_v1_7_data },
+	{ .compatible = "qcom,bam-v2.0.0", .data = &bam_v2_0_data },
 	{}
 };
 
@@ -1261,7 +1281,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	bdev->layout = match->data;
+	bdev->dev_data = match->data;
 
 	bdev->regs = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(bdev->regs))

-- 
2.47.3

