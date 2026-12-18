Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588671;
	b=bpn3TgJkUPpV1er4QvVI1Raj9Mz7Dfd+xJ1T4Ky0Y+7MJcWfUj0Udzn+DkSZn+IORKrc
	 XLOV79oMLaTQ+m4AGJCQVBf++khBBrJ3Wx0UhdCaK44NxCKVrY3dLgch2XjWNDWIj/8cT
	 O/5x7XLgw5y5GUHBR5kMArl0m07or9XeR+ar5Nvpdv7GMQrq2BR78jNYpS/Rog5XM/gXT
	 Qt62EcrcIaB/CeKEj34r/2+e77uo8eg3YNm2Ha7j0xPCNn6+p80nUczP7Z8b5UIajoBir
	 BZY9EMGd7b3av5wTSkTRY7xGolVnpVU+cpqB8kz4RtZSEjm2oGd4MMUGpIcxGyJtY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
	b=Fxj6Ph53NV3DVc4DJIOOSa/EUjaJ7RzMm6ZQdjZ7+pdHSjl4gLK820N+JNIw+YmEpAU9
	 VW2DR6iaHNqj7RF4cMXHYQL41qVbirMLgZmiD0THE+yN2mmnGkQwoglQb0VSONm1Xv/eh
	 6FoPOGxPAimwcZnSACQTM59L4w43Kd+IBpDPZAG/o72jrduAI4IdUIt7SBrtlyexxPaMc
	 /NVcX1Nf87OB5HtrDrbooKjbsFKlhBfYRHwfBYdskk5BRvmt1BRxcKS9OHIFZ9c4Y3D5T
	 1SE4gNIvqOA2x5oU4hmSLdKxp7WmylyyfKuv7GV1+m1u5v9J92NtQvhwyKF68U8zQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WmLf/OMy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49040606A68B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49040606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLf/OMy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4nE43006489
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=; b=QeLNLfiY8wwdDJuP
	8mKJUZQW3zEN/0J8ETAJqXT9uwKozm+IKU17EbLNoSDpdbSTTQQI+UYAL5zbzE5v
	+HOz51Hsd4eB0lkdB0N3n2bFTFug0k5N+jzDKEQR6EEQwLYf7M4l928q03c9xJwu
	3iEEbVLwagYPt90wVAx3Gqzeg5F7L9u5g+U2S50X+f1yrbPX0K8+yLpAgjYYWMad
	v7QEGgph8iDoxvmcfw9AC6ne8GD0vKe24ZwCLOprwmluw0+6B71a4OFniiWqITMH
	eraNHEAI2x1YrQpzgpdGyW+vcm/syu/MshvFm+RxoYlNLEE0OPydLIutt33rNc9T
	AsNfNA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg0tk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso106454485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588668; x=1798193468; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=WmLf/OMyR7Dmk+NYEv4pnRq7SjGz988F8akCDNOf1iuEgtg5foP+3fc3ZNvxmOxUbU
         xdAgYQIGY3FppnukxqawqYCVzD2brTdDMxSwMyXFnT/yMv7gufk7Xeb5XekB8EQjFrka
         m2sJin9UkmkwbHfDyj+ryYTFYq0ZcsdfK8mdD71Uf3hNJNCPxkkp7eR+R+H5ClSYZP6H
         jUaketMD4FSZvQ6KpCFdFxDIZeuB0Klpx+AMPF65cYvouEZo041OX0eof2fxsb5qugjn
         o8Or0i2LdehY7WcvU1uC2SborvIfajj/XkkCm8z2JsOmXwsRweE6YHa+UTe9RnghC/YV
         YbBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588668; x=1798193468;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=FYXpoRVMnLKvjT42RGWoIzpgimSonWcIiD+L0nP16tx354HWs7ZOhyR1svAz0/ADeV
         toNjzphSmlBFH19fFBdaWrMOW+JP2hCMSIW3+2Vru7BW/HNTTT+EuOX7RNHPEQECaINi
         O2Cjx6k2BXes6N24j8/qNQvMekx9zPaVLMuRPskFntKWII1hQvvNzz9URZjcwRHjGxML
         W+HI1q+tj2dd02G38ey2zeyy94KgEEaTfXNCpeQV3sf/4hAofY6xSirsYbsmj+TOGTJh
         nQr4PveoNTSQFOPCv5+Hf1xLMr1pfsmqBkiQ4kyNZR+AP75o7pu4gWh/0JBWziCLHzLt
         v0Mg==
X-Forwarded-Encrypted: i=1; AL+hErG79sGxJSeO53d3L/yMKA5aFrTQvZh/9+Zw7SUwJY8mqKXlUwL6zps5m8HRZ3Mki/6pnzR5em4vxRCLk1Zd@vger.kernel.org
X-Gm-Message-State: AB4q+uHjt0SbNtZ/iumPWuYsvw0/pazVqmV2/basT+gT4PE2nwTYEgk6
	xka3mrtMPeUWkQo/eRoDpl+PprxIiZvSnTDsaSWiDkkRxs1wQE/WdxvToCYGKZjsF1aZdhHuy6b
	bzUn+W2Zp8rzx1xPsqy9cK24wzGZJl407BwgRSfPLYu5kb3v8jiH+f+Ax6+S9/fuhsPeW
X-Gm-Gg: AZFdTZfum0IUNzpV+kjvfL61Y/y7oRvPQBtEB3Y4vceYVnMfVZto2/rb9EjSdEsXCi1
	Vj2vOrYgV5tgn0PoOCZMRPDG4vw8cxntUhefmSZDC3EywFhp/8kEsDzH/ZPcQyEBa01fTwtk4ML
	YV351a6fJvB5hB949iniiJiJgu3oz7VVw54Q9U277bLGGypZaOTGLXY6XULrgxuRemFOqoLjz24
	Def4XJ9/gkV4Tl/swpZDk8Ld/NI+4J4bEI/ohIJv9mOvMm8O5zPK1/Wyomk7uF3qzVm4JbnBi0M
	Cryn2Oe0S5TEDUOq7kQNn62/HewMrnfTIDeOc746aoJXj1e8349wIsG4a0WQp4Pe7g+F8hmwSng
	Np0eKhr3dQAHispKZakoSsgn0AfRUXDK2LPpupjSjc462mpLpItmwEf+Senu2IOy4X6XRsj9hXU
	93crPcVlgXCW7XXm1k4F71SSkzUFwM6+zqsjsEKbXhYCylK1Y4q8iy5jViimOP3z6VmQAECskoX
	ya3K/laZzmV0H+TKqP8mo8xPq5GrikeDrTkvCc=
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939231785a.29.1797588668293;
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939229885a.29.1797588667844;
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:04 +0100
Subject: [PATCH v10 1/9] i2c: qcom-cci: Hold a runtime PM reference while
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
Message-Id: <20261218-cci-imp-v10-1-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: xS-1MfD7067baiIT1J8ldNr53Eg30Q-T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXyoYF3d9G0spN
 tQ9c0gzTlhL4atbHlFBYgNN9xMDIrrgkItr18J1PTHGVUnH0cJrtfN2pSZozoAQRC3+4qj6K8Qy
 ysDU2dGS4rGF2RutKSiexrnqtNPnXcKHh/4PfGN279offNWZRfXQfLSmr7zsLHLN5xKToKefWVA
 okik3u2dyV6DC4PUMi4RhRRgRlRPWA1Eg8Rt42aSnt70cqj6dv0SlI1vk95JEEsvK9Sl4h7N54f
 V/RJkTH0Im9RkiRvH67hke0r0omfFA0P79qELlJeECdK+j3CSwxOLQgcogvmcCL/FZOwpK3iuu+
 f9/NcPPHRn5B+pyrbt+MbX8A9r8LtPMRW5zXsA4lo/QKZtN3Is6cCneXVSXOQeRotydRVO5S29Q
 QZhYt0tGeOiJe0MGlXXGsMsJbg2AvOsqL+yPXnwRJdE7qeGDizHOwaXdYp7KL8YFaEJmnKFRqog
 5jd9aaVzdlEhyIKFn6A==
X-Proofpoint-ORIG-GUID: xS-1MfD7067baiIT1J8ldNr53Eg30Q-T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX76xbludRpyu6
 RLaAsRurq3C8N9P43lOwmg+hSSLR5J6ZecoALPbgQakcZqwKkh54fjxNu5OlgVJvF7Dsrzn9e4n
 ij39/nS56xBALHTexxuxBk7SWqCbV1g=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b2506bd cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

An unclocked register access raises a NoC error, which hangs the platform
until the watchdog resets it. The one-second autosuspend delay usually
masks the window, so a plain unbind looks clean. But writing 0 to
power/autosuspend_delay_ms before unbinding hangs (tested on UnoQ).

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

