Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585307;
	b=CbKBxaKu+ehah4BmmrSEOI+cONbZ9h2TiaC5dn5g4QJy20yzn2Qm9yX17oVYoGA+vkGE
	 1GnbR08hiOxbMV6y+4pY0X+vX2r7rqKJ3mHshUYEKlavAiIoIOaKFZ5HmybhR3b2Po5mI
	 Fufbk/Q9C0bvzDPhd7qDdLe1j466K4Qh8V5o7R6s4fRyQouYYShGmd52VwKvijxqqHqMZ
	 cLVMWP0V6DFgoG5ZA3PLzKLwrJBdzJXaRhh/1gKNsAlUriO41837EPqHnl+a+Amdsd4Tc
	 1b+si8h1h06Yoq9E2pHlraj/qMYQALd/b4sew5g/h/BnJgzJMkuKWbMliJoVUDiE0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
	b=VqkvkwKf+vAqGVNJJq8b4c1tUv3otlA2PB+EUeCTnxLKXW2guCNjlgMHDODpWxLEidts
	 g2aogxGQjO4uDTwLaTc35QhrUhNQJ+2GxSk4UNnU3xVx7++FTrNsrIayyYXXiFOU2iUl5
	 GZ195CYWrl21UhOpbsfCBpw5YOW56sCNI7eBQoZgLG070aNVM2RW7OMbD9gKrhY3XW2Zo
	 PYbYnv8bLpXvspIjrghaOyJteQmKAQdk5CdHZwih2w/REF3gXEKdlMD4369l1+6IR62A8
	 JfRWWU9il6eBcTluTOQ4591nb5OzeCrC6AQEch4VNpXfRjBhKy2xs8N23Wy+PWpQmcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3EQHFI4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9fWyphA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB27606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB27606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3EQHFI4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9fWyphA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QGKV4066405
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=; b=K3EQHFI49jSAvSs+
	tBISTtdHZi/Ndq3jkuavT6ry8Uc/XP0dZ2pZ+YiAT+nmHmDNO1hrfGYwNCPsGq+a
	RbHJHROo02CoLQSofVVnba+DZ/6yeHm5uXXpYrp//fu+Ucmvrz3XG3zlJm5IcAFS
	R794zzhhIztbWakysaEewPRsDn9Xl3by0P3ZFXATyLa9+mwj4MZWt+pz1AJckUHj
	l6rEni7pYTUyEko3nGXmHDzJLxNAsEadq+R+V8vgbaiPE3P9FkQQq9LW7ULHkhWV
	mO0ZHNR11FRvvksJrmyaezq4x5hXCsaTbue2Xr2cGGmrYCepsIlJ1hC4ozXuaQDE
	8jh/5w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp95wb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so296763285a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585305; x=1798190105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
        b=j9fWyphAyaPdbRbuGzx7n9N55bzrtjhTC5rInuO+hUNKRj9EfOzDMt2uKagq6HwZ25
         NlhEMgH/GzdaNE5fs9EpzYlFJpNcOqevyKeX2/fCSNN63cULGQT5yxqUAypJwbNOYk8w
         558VUefJchTdQmufu2l4vZuVSwuZ5ZydASII09z7iHSE5hkchKaEztv65JkaGKMPeN8m
         lvXjguhTTcoLoH95v6s7TXLqTAA0tltFUi3ESsdnmWQHw9IBofR0lu4OYaDO63lUlSoV
         zI8+ZY7pDPgLISDH60k5TiOh89CEAq9HawdF5IXxt+qylUORzJhYgqmvhcdIzFUlB7A8
         WORw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585305; x=1798190105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
        b=ZkocRKKZASNBtdQP74KRjg93Hgyq5ER9MC+0ehKlwQ1wcJMjSHoEbyDd8eJKr1lYRQ
         7Cbk+wnOB71PtjCujwn5yjd0/KhlOJfe+txFhecg/a/JjBPfzzO3j+rOKGLiHbmu9isz
         7UHgz84HPvTuWeylNH9e3obbP46yjcAVHOj3G1dDvO44R8ThPHG+m0Y8lqshlQf9g+vY
         pmAaW+htpBBIQ5hhcFyhjDdSexcVGxYmehEXHaE/hcY+FTXzhLQbAVkEz3HT7DBTOChQ
         5UTgi4aYrb57VWcsXhex7fkZfwd2diQfmmwJyCZRXDSsb7lJEi/4sYEALM/XpSdo+BRj
         KBaw==
X-Forwarded-Encrypted: i=1; AL+hErGrlVp6kbZ15O5fAngFrLY9DkUK3PvQbWF1J65MvnC17fWM3G/tHZr7OYiHGOcOU05faigzR7r4hKdGWWDP@vger.kernel.org
X-Gm-Message-State: AB4q+uEC86MOVRsAn43LNTcwD9vVgHJy7+io/m/zJZY0EdvxK1XaXPft
	rMYberbxlWiaN9MdWR7VvLeMB2d4XGtkRpTEhthtpGN8673ZN9OHrSFGmQo+/15npQc9H5r47CW
	CQCyBB8p1BbhD3CQU0wHlHH9FhQBcmH+iPfmwYtiN7YOU6qGCMiMo2VJG1TsyOhw2UOyj
X-Gm-Gg: AZFdTZcF+AB2t4tLrBNQgCCOPgKP0ZWJfMOpao9917QTctp6VjTfa2kf56Q9ZoNmduF
	bX+jhbq02n4KTjVGLQ+2NGXQcSdkzG4Slj6f1Qpf4j+QteEMuGp+v2a/UFPGI6xfgxrCA5uHccX
	9Lf570t9HUhFdr3iQtGheGg+TnpTezTR5SDMtEt9SgGPU1CcgSwpjDwkAffh2r1+ufd40GEdMt7
	a7Cy0YGwQWxxWHh1JA7LlHddpx0E/eNC7wzreKXy6z4WFLrRgo0kXh/NP5LRgcsoCF8Vi+Xy74s
	T2jc9wRURzJN/r2o9jWELUFs1qxeMp/GF8OaCUB9/CUOv91WGCO18U+hkoVuhBFy4chLWSXb/Hg
	NBrUAdhZIeT8P435TLH7FHn4hsXvCDv8T7f9jW8rXj2vCuYN/Tr6rA3hTqdTFvjikqd4vU3opJF
	3t9Oi1xmmTsTTg7/uWd4CnO6WqZKvIrBxNa0EjB0+Nd687AoeQXWE=
X-Received: by 2002:a05:620a:1a07:b0:949:49f0:3adb with SMTP id af79cd13be357-94f0f2333f3mr912671585a.3.1797585305203;
        Fri, 18 Dec 2026 01:15:05 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:949:49f0:3adb with SMTP id af79cd13be357-94f0f2333f3mr912666085a.3.1797585304666;
        Fri, 18 Dec 2026 01:15:04 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:15:04 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:39 +0800
Subject: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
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
Message-Id: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=1701;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=dm9AyCr7yezrpD6ATJwOMn3NVFjwinm5vAcy2RVOyio=;
 b=dS5Mrtp6fL9RQLrygwjOWowbq1J6Ensei1z8C0oojsNRF/z68Y3wq2cOpEn4vUNvEgwLWWeoL
 l5ZtIRr92TCCULDwK4HKJaFMmFowaM7dajldueE1Bx+Fk8jqqDEG9m0
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXyC9IGOWkdyc2
 LFz1AfINkdLLbqVlG7OkGt72GD2uyzLfzOZwr64sZUr2PFefn7FOS0Of8Vn3/R45z1WUWLpF8wS
 OpWu2y6x76wDLr7oK0FwfgBArjWpLGI=
X-Proofpoint-GUID: Co_k25vwiaTrEa0O0MxtHoBlnDqKlH7M
X-Proofpoint-ORIG-GUID: Co_k25vwiaTrEa0O0MxtHoBlnDqKlH7M
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24f99a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J07SpyfNFAF8WK74auUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX6v/7XZt3RIcA
 zmoVdRKLRCVG2AJW5WoU7BcUR+k9QqC35qbfhrwW3CIA4uO74j8HCIgBVrfZ/0ZMrCVBY5JeIlQ
 QJW5OFoCbN4Y+qm6cSEzLwRcoHDnccjzc7/o5NfWVNhSbcJFNKOfmliO5cb1o7jwrNLvJD7wEgt
 ipdQ+6Uf2L4Ym9wHPATVSprW/+tnGpnwiZBcRze28/az7doEo8flQf0WANVs7+oR2/j2Yhh8uV6
 IwKT46UhlyhzqGnLKWGl5RvVEWhiC/BgyFMi3Ns41JBuLcOBTrOR3mn1lWJMheBj2djIrPtHkcr
 GfuWYHj2vv68I1qsaDsbJlzzRZrPnd+RmBHGqU3Fl2iZnloNemSxM2HBYMDKXNcmvAp7KHJ5WAq
 gTRnW7kzX+pTrYyQij7OLMhHRYozi/7ADZizSWCK4U+OP6sPjn2wZELDNhCn0M1FaXdhEPbxkfC
 41gJOiixLoFsY9WazxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
wm_output_map[wm] into "line" before taking vfe->output_lock, while
vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
index vfe->line[-1].

Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version Titan 170")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 9606236046629c2210740d829bbf5f55cbc09f1a..11a1a18dfba1c156ba0dc80f002729cfaf6339ab 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -467,7 +467,7 @@ static void vfe_isr_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
  */
 static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 {
-	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
+	struct vfe_line *line;
 	struct camss_buffer *ready_buf;
 	struct vfe_output *output;
 	unsigned long flags;
@@ -481,7 +481,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 				    "Received wm done for unmapped index\n");
 		goto out_unlock;
 	}
-	output = &vfe->line[vfe->wm_output_map[wm]].output;
+	line = &vfe->line[vfe->wm_output_map[wm]];
+	output = &line->output;
 
 	ready_buf = output->buf[0];
 	if (!ready_buf) {

-- 
2.34.1

