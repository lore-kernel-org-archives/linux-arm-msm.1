Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330314;
	b=Vv9izYh7mfGMX/GaEWbBt4eAVaUOCtxMOS/XdyHF18yV19Zth8JNmD65ASOkw7eHdU5Q
	 rDGxepcZNiFxPFF/KCg1mnzNHwK+Y6pwXFI1iCbt6jg7oStqBP/wE5l8dFlSf7IEB5Q1H
	 w7G8JpwKXk6aZOFlRcMAaS1BkH0JxOu6h9DoMDByoTgeWy5Z8hUPAIUR+S36jn2XcU1b7
	 HuRp9lgDunp5bAQxNM/jGMg9heTa2vjoY6Kn+8JkOrZFYVcJyuMBi3rUTDLIRk2xjNYX0
	 Y008YERJbx+B2YC35WXL6h6VM88tepcusNjHaV3n60vVpKBNLm6R19sddfhY0/ExeVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
	b=43g3v+9wf72Fx/XFME7gcoUCZ+Dgz2ih9lhT3hqlsiVySncIHnRYO2fNKp7BI2kjYDi7
	 rv71JT3eZMijhN18G6FYnm7AubfBRzHRJdAPmX6COFaO5IC0kkg/bI2oxf8UbwxZGbWk9
	 iUY/1vKMpqWQcVVNCDbCjiRG5nvvVjryZruyDSHhHeHEWhyjbV34geof+b1ec/DJmZJ8a
	 QcHWJ9Zcfo/pIVNXx12ELpsO3KKpzieW5JzvCl2Nfm2gYZSGvY+iXTsdcddCgk/J0rXjE
	 D46HHE7qy+ldLLfYDdewZ0LIcbOE+uP0NKAbbBhC3f82Mae31xwuWPhsrui++uR+fAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kRnLZFvm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEi+SStP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865D460A2639
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865D460A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kRnLZFvm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DEi+SStP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cl9k3917494
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=; b=kRnLZFvmmgACZRQm
	eLnIvJrKlMc/EDV1JGAoowkdlNV5lYuBMxw3E9PPUygEZ939AxzvHxEZ4qY4OXSa
	jRMyPTyjCc68ztce4XH+VAX4ddomlEhQ3SI7xB4GZYGnFgKNP6LC0ngSKVeuHtdB
	663dQLAmPkgWxlx57OHIjdEAVbdblqftfoTWL/Pb8l0cETqlktYkMkUKsmgwJps+
	z6L4mGCSIj7+5jAesej/pX2W6Mz5dP06D1pjL0i1/CMI+3ZOf9/YnO8kLVdpD0tB
	Bfg7PzngfCFmNOiT21puVXSF1Qi8pfoqf2ZaBmZgxOlRcxmTFNIp3wCUN/n30bg4
	sV+E8A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrseb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:25:12 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602d358163so5651541cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330312; x=1797935112; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
        b=DEi+SStPxu5ix7m/38P+k0iRPGSoQVXfvGhUrwuLd67/5PhBkbmksBagvyruitZDeE
         QtJViMsFWJ7zsjbLFSRDoecpcrzVktsvDGjUcr02+eNXOinZkVV8JG7P7d1WmTNYIgLD
         6RSVjkq7ADFnywXgvM2oB9GskioxpoykaA0Rwpflby5V57VC3LjriWkQV348HCKel7vh
         p5OeXAmH5EJPVgA09afCqVAdrHJy7husEPbaqytgGDrWRytdSkW8lOJD5f9pzakrTKei
         zZQmbQvkpe3WMODdqsyTWQGegE6zcOLbTZwMR3Yk5OL8BP2nPevJ9e06YFMHUZ1ArtsF
         daKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330312; x=1797935112;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSggYSOnJWnmd4qxlQVje2uJmYz9tcxqgs8acyLFmZQ=;
        b=df+Rjz0hEpfWLQW9jHvvve9Vt6bDX/TpGlHlDyyc6x5XCcUjip9C1nGet6NRkAs1tX
         WsphqwptJKts3STs+3GOnJaAzeCigtyxjpPDbQSjj6tsHVmw0R7UcTexTQqZgA2BLMVo
         lylcQA8+DeXgVOmxbXq6RnvqsNg+so09cOYtFHIkRLypisXZe+jW9uahhHgb8Nc6VVp1
         +SvkqfTLb7wvLmQTdy4AMaZS7n3K9g8BI8ivZG5c/W7DeyFJG+OINgng7UzaJRfkY0a6
         b0K5qmADPjsvVx8FaRBf0RAbxss9WfNPMrdGRbn0j/7bZ+1Yi+X0McsMnMzuZlxyy5tr
         fDrg==
X-Forwarded-Encrypted: i=1; AL+hErHYgO9nXwJK0J4HJiazq0K+QneD0bTZwE2yQQaeFjdEBLH9Axd0/gPxX70pFe9wuyWyrfUoUe/0LUNZOlvC@vger.kernel.org
X-Gm-Message-State: APuU4Z9U0swNLXdSW8Wrm5CUBwtp6t1iDXNHCU9vOwTFbvdeDr+o6sVn
	dWpE3YqjjTgykO3+CA9xMUzHHxApkR7WlBFqvagQ0E6zQI7vi8YfbYF5S3v0EBWXJM8p/b2u3Bd
	07qnP2IaigjYubDerhYpWEvwjVg740eJVLl4j3ki6vSuaEO19c0qn7BaEqslfANWSe9rS
X-Gm-Gg: AZFdTZeykAbkQxR193njc9t/ZFdp3rjPixk+bJIBB+i0BoVHFsCefbd6pljdCYYT1kG
	An3eF3tkpdkeaIcekBC3ulexHq10UJ+Cdy8ruXybRtsAVKhxCy8dlN84qn/O6v7fE1wqYeZeRol
	Lcqy62IURM2RbWhCJlCZkTgEkY++Fc2heoQuzdkwEk3EkyWbErk0+ejkECRFN1ovd9L6o0/28wQ
	mDvL4kn6XPnGd9TnBQ13G25s1z+53BBeaDZBAgiGWI+xmDO+1Tx7U6OYg4eMNGF1hE2vMZogwG3
	ztL900kEzV8CSg5T2wJQ6EPqJWJF3r3RfsGyfWr+N3o+SPgBwpHatVXyzzmbIHUtMgRedg3gsTV
	g29yifwyy+LIxTcUUqjEQJRFqenCuF2XpSKcIFFpkMSK2Z27DC69xSXypWZ6knyl7aq6nZMOGm1
	Cgt162AL5wCqUfBobDXX/eP5IGgkpm62uWPIia1EuWd9Yjge3d+wNOfpbw2umldT1H4fw+K9k+t
	B2ACXWFCEF/0NioJ/8ubpcipFOzcQ8ea7n9gdA=
X-Received: by 2002:ac8:6109:0:b0:560:247e:af7b with SMTP id d75a77b69052e-560247eb3b6mr86308731cf.77.1797330311850;
        Tue, 15 Dec 2026 02:25:11 -0800 (PST)
X-Received: by 2002:ac8:6109:0:b0:560:247e:af7b with SMTP id d75a77b69052e-560247eb3b6mr86308461cf.77.1797330311190;
        Tue, 15 Dec 2026 02:25:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:59 +0100
Subject: [PATCH v5 08/15] media: qcom: camss: Timestamp buffers at start of
 frame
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
Message-Id: <20261215-camss-hw-ts-v5-8-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: 7qtLrTaonLez8dIdNmUB3OkTizbmAY2M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX42VnImLV8ujo
 AbcyJfuLa04mVUY89O9p79gXhlwPevcZ3rc0K7n7CCEoXHXzXz8zeYwWVqzNe/DIgpKf7PD9d2P
 RFYuxp5kKQ6V1cCn7rlcHTgLqw1FMsM=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211588 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=d6NsCnqxkaT3_V1LjFAA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX5blGVsJ/XAY9
 5ram5wqZ8ktZf0i9G9fKboUBH8EGSlEqF5yXZCZBxl0f2AkwE2CjvHAIvcpzuC1zedTwQhAWIe6
 RlEtPsSaznufe0B0pIvXFd3QHxe+2U5gCPH5ksbOAydn9juzztP16GKg9y0sK7NnoQGqY6JD9Dq
 yUGNhOSpkt6WJGlDjomv8ysUjuKqxXKODWzcbAAFLV6MOfsIeA094NZxO0WyFnAK+SP/e+nQUQb
 kYbct5fPtLBJcrdG4bbB4UV9HrTrQrquUe3sKTMxhoLLCaKAVkvxYobo6UtlfQw2u4XFuBnEC7A
 Xvjg9PezJ8ZN3Ql+Eq8uMXiVdeqSVV/LStuk6EY8hddPeXSg4l2byKtOH9FopuOSulbqiv26kvV
 5EYRn7GMJdJirH68pxiaQ28di9tm3tyeudiUGcNcwzNp7er1lWTmYO+O5lnBP7C19rWEZLZaZz7
 oruOa8AXtMXuNvtliDw==
X-Proofpoint-ORIG-GUID: 7qtLrTaonLez8dIdNmUB3OkTizbmAY2M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

Buffers are stamped from the write master done interrupt, once the frame
has been written out to memory, while V4L2 defines vb2_buf.timestamp as
the time the first data byte was captured. Use the SOF time the CSID
already computes instead, handed to the VFE the same way as the SOF
sequence number. Hardware without SOF tracking keeps using the buf done
time.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 9 +++++----
 drivers/media/platform/qcom/camss/camss-vfe.c     | 9 +++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index d5777b93cca97ab6643ab15a9d4627e09cc50208..ac110f399efb7d503f25b674fc35057e0322a65d 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -490,11 +489,13 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 9b95a64e1b578797162db5b7f1a33c23d6f5e968..4e0a75f5652e6a487ac1feb0747b3a5dea29efea 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -438,7 +438,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 	struct vfe_output *output;
 	unsigned long flags;
 	u32 index;
-	u64 ts = ktime_get_ns();
 
 	spin_lock_irqsave(&vfe->output_lock, flags);
 
@@ -456,11 +455,13 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 		goto out_unlock;
 	}
 
-	ready_buf->vb.vb2_buf.timestamp = ts;
-	if (line->sof)
+	if (line->sof) {
+		ready_buf->vb.vb2_buf.timestamp = atomic64_read(&line->sof->ts);
 		ready_buf->vb.sequence = atomic_read(&line->sof->seq);
-	else
+	} else {
+		ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
 		ready_buf->vb.sequence = output->sequence++;
+	}
 
 	index = 0;
 	output->buf[0] = output->buf[1];

-- 
2.34.1

