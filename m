Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594969;
	b=KBfuaX5i/8i6O74PAJccDg22L9RF8D7UxlkaCUdXd4jexmVqSyhpMregU85DW28Ke7Gx
	 YYyYX6tnP70liW8sYTrDj1Bh8Ba9wcVrABan23RrfOrMaw5BGNC/ANlKv+t1bqNztrT/Q
	 aw8vucR80Jj1nbhksGMiBUSbcCeS1wxQYePi++6Q03LB/XUpNjoVhpZvNgt5dPZ25s7Ur
	 gdtifqSqEtf7QKeBH2fFdJlaxjydLKuKmNkHArI1AGRK6uV5TAs3JTtgLCtzdDQCVmLF3
	 EMGyAJ1aY7nYPK42EhIrHYXONfFUX0nNoVaQZ6rBnvkj24EQWMLmD52x1JXtMKfn7/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ax1SPPO5Q+bRbEd+SEQUKtCCysUX3zG27k10hxNcQ7c=;
	b=ZqR2moIq+1iDGKN/LKlDpO5bwGPR9Bz03ha4tqP7+/tf+9FCmt4hEMiCvoo52iX1/IqG
	 XcEDpQHXbT3+MkI1xvh31f9vnhMpKBPdc8rDOMTNVhkvcTQbze546hTb4OoXCvnn5Tlj8
	 fhSyhENYAn25R12fLaHwKWd11GKrVftfYkfBUckfLerXI4PeBk7cdsnQ7OYvEMczurcwB
	 0D7v18dDgCikP3d+InGsz50DxQV53Awa4/RzhSP252uG+O2AJvd+0XlbKy+BBkf3toLN1
	 ZsNAWvcUIcTCzsXf/DEEgCKU9sePeZe0TNxqIN2JqHFrDXU0BH/rqUi+a9q5NtKtudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D38UZB2S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a+KEdjzm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5811606A68E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5811606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D38UZB2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a+KEdjzm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3aB173449
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ax1SPPO5Q+bRbEd+SEQUKtCCysUX3zG27k10hxNcQ7c=; b=D38UZB2SkRlVVPXE
	roL+3ZKqLnO9qtxvutW75qwEGRg825H8V1K1qHjxO/ZIuXR/sSqzDgjnXGJBfups
	kOb+98LhXTHc/rRtxHV/GEEyyV+JT2j6wm5qBOjj9RNiykGApo20ZAxM9j6DPOym
	X5pvYjmeOPlYH/TiQl/FG9LK4OwP1qnJgvxcWtWxCc1NJGtdAKCoofjEhsb1p6j0
	t3wdRXCC2u6RKj40QtW8gT9//yL6+Ho8z0ZFbPqn+7XDtWMmDZCh++kaTBFcPhqM
	d/7ZFftL5K5xsZtOIWmYWuUiWM3GG2CbVUnqMia6Ft7Ji5M42xvpsSdVXOWb6MjA
	3PuGsQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vme3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:56:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso176642985a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594967; x=1798199767; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ax1SPPO5Q+bRbEd+SEQUKtCCysUX3zG27k10hxNcQ7c=;
        b=a+KEdjzm+tLM7imAzPOv3a7wRCGqSjJQoXty6OW6F6fqOo1491QQT4k0z6VZ46JPSm
         /QjcLRGfNnpKgYT4bzTtb9bUKanrESwnfVxQPVR/IX2itbxC7iIE+qMwgZTrEdlbPL+7
         7m6wd6vTY+pXsy+f0LKgTkqoY427BQnaYPUCnC50pVECsJ9CCTeAS6J4M2NhsBQI5XIt
         p9ntQR/olC1/b0Zbj8GRDBV+qVKRvm8kWdwWoXLEhlHjv0GvItWcJJa+8eYGj8aBMFCM
         Fka78Y3X5Zep4Msy5HX/BF9Vbt4sAk1PUj4E7Gz0GNJeWIFUXywCwk4+EqRMfBY51byq
         iJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594967; x=1798199767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ax1SPPO5Q+bRbEd+SEQUKtCCysUX3zG27k10hxNcQ7c=;
        b=uQYF1WMUKSLJw+pQt84t0liF/aB22/IAx3LkBs+Npyh3jlsy5pc7EcIpwJZjRKyskI
         9dulDK/0WrWGOuNJ4xsg7lCcCbuQFC7VFHYRFYEYn5F3x5W1Ki1D63MWGfi9C/crmJk5
         ds5wBiZelNhELyIlyLDlUy8lzhXAMcdE6UYXrPgUGt1Au5sV5iYqH50f0S8Vsko4vHec
         hPbtEqOeOgeWg5W4BUOdBsMEGjsSsJXJj2iouzGPuI7FTZ7yMJ7usesbYm3vxN27yg6R
         aen5xI/M/rmdpqT2AVQRKuh3Gbqxnqc+PBM7D/AMO9vcbwHXLJvhPu+lw7E7FT2803lT
         1EZg==
X-Forwarded-Encrypted: i=1; AL+hErHkN2yKEv+GC8hIaB30la9p8xKxZzuRwRyYfCWFKECjGHOBtrQ//ywhq7sbuljeHe7a8HyZHW3N3FqdpA/G@vger.kernel.org
X-Gm-Message-State: AB4q+uGlFlknOEWYRBmO96Iy5dwAnxqgE5QZ0fYcA8hUF8Oz/5IAiCb4
	5xyDnUGlM8aJ+fwBv/3Cq5JnHDRDLT03yJ1/u5FvWV9uveKw1GqQJAaIfnvNa5yIhNScD0VmFBp
	bvmuX4EYZ3YsdiuLZJIf40ydgiZ8iUAMxVaqEYGciJTz0X2ZDE2EBVIXDb2w7vAjaeFhD
X-Gm-Gg: AZFdTZeH1zx1n6PhwXx7PRmO0j6myOhpS9etaf0YcDDandtqtjREh8k8kLKRof+MIKj
	5TOvFFt/cbJwSSpgi9jlyiAFOYIH8hm0k0rw8H+teYvMtDcKfo2e7SSdYp4JQ6DxQViJHDD02+J
	ca3fRVd12SsnpvAlH3lGa0q2Sgih4IwP+Ea/PKeRhK0pCMUNqfKTAinX8XOxliWQqPI7gfhmPOX
	o91EyqBPhfabss29uzYVyw2rfZG8ac3LGhsZl0zNDuuhCAQzD4crsI6hRnqPQzDVVs7N4SRAXIZ
	W1eESor2/EeNMKAbFpJPtsGS4hj641qgUGFwT0ynVcbznMaw4OXHnuuV46d2gMgKD44YzimVVet
	2q4SWZo6zraFrlvroWCcwBs4q5MguEhnm/wm7TURaXoJnTiZJ71F9TcraozO4IXq/TcZSa19xhS
	TMy1Y4s8Dn+aWrYJPP7cHDG2uvCh1MjYVo6VJMLA26ajzxWunKy3Kh9dtgysTPQ3nWWqtjwjmN
X-Received: by 2002:a05:620a:688a:b0:94c:a422:4ddf with SMTP id af79cd13be357-94e6d9398a2mr1209897985a.28.1797594966917;
        Fri, 18 Dec 2026 03:56:06 -0800 (PST)
X-Received: by 2002:a05:620a:688a:b0:94c:a422:4ddf with SMTP id af79cd13be357-94e6d9398a2mr1209894585a.28.1797594966368;
        Fri, 18 Dec 2026 03:56:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:34 +0200
Subject: [PATCH v2 11/26] media: iris: requeue the DPBs when
 V4L2_DEC_CMD_START ends a resolution change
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
Message-Id: <20261218-iris-gen1-fixes-v2-11-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6275;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dpZ2PkpW2VUaQXuxe7vQb8GdfiYuzzImxzcMwpHkdgc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR82dVm0ZYN2eNRiEysv57CzlZBBr2LB0aILi
 apfwzj380aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNgAKCRCLPIo+Aiko
 1eO8CACPgMGEo9Uoqe607ldLDBh7uSC48NpUI1HedAURK42deIpOu7aF07MLZwU/JGC1uoeyE7O
 U3RKBGSF8cgI2cLecqVvFS5xUNDoOcA/7l9NhtJyScxeykr9b/VpYuBCp16PIUGFY2at8ZHP6v8
 sXILgrFvkCFYR2/Ud/5GZy3EO8njF28c9+85BbrY7FjaExvLuRNU1trHaQc4aX0LcCUU6XZQPu7
 D2LlIZB6K5ZzVv2U4ZSSultRlwuhUHguOzY6InaxGhDLYgHKxn0cy0XhbQ8MGR1ryno4a7xP8KM
 ZT3AazhvJbh0G+Y7nHMew+TpTStIl/6avkVkWVuwxIRRApoC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: uqF57lp5jHN8zFR4dmk_6cs0H6H05v3-
X-Proofpoint-GUID: uqF57lp5jHN8zFR4dmk_6cs0H6H05v3-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7E+lpn+h2OGk
 5oXQ7U+kJgKhkHgVTEUOEEoFkXURIOKSR29ohWHZYjc2qbWiAgLn8ipQw1ZvRx6yOsKgHp7IZkG
 VTTaYroo2ihrtEZRlcBXgBvbkjKhzYR4lg4Ez0zBTJHkpujxKU6VV1HBTOsXU3mwro0ZcgX2St1
 BSrTue5xoTXlLF6pXsASsTXHW1R29t8S4J/I0ErfjCIIfLirlleVGiS6X04w0w3cCONo/CdNt58
 zQ27c2Q0TP+udwwVqAQBLR42kdn9xKQwQbqbxU0Wsxf28Q4srxUdeipaHH+ZjQNaaiVGsrmKYmB
 0/9vZlshFGNeaTYqgOmhlhokDeWVpUk11G9Rvfnl3GtIzV5jKQZCtF6SFeC6n4v37cIRNVYgiRu
 5vLQfX2IloiPpJxcL1a3F77kYLUIrvbbWdwz/aH4QZsXn2F6nKiAD+rICeBza3xwYKbdmJihuNH
 bQOHeaWf8lU1E6LGqAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX3keJVxSseVnF
 +GpPEJlt0w4lXSFqZ11zz3NMfgNbM1DzciL/RyV4DMUbhSwk+ZJK4JcCHBnWX2d1kOVhrigr/HQ
 UwPNF26YxrwjrH2f2AerlX1bnLmhX4E=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251f58 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=mhdyf8IWNR9DP0C9iXQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

On a resolution change the Gen1 decoder flushes its output port, and the
firmware hands back every DPB it holds. A client that restarts the capture
queue gets new DPBs queued by iris_vdec_streamon_output(), but a client
that only issues V4L2_DEC_CMD_START, as FFmpeg does when the format did
not change, resumes the session with no DPBs at all. On QCM2290 the
firmware decodes a frame or two, then stops answering, and the flush sent
when the client gives up crashes it. Every VP9 resize vector in fluster
ends like that with FFmpeg.

Queue the DPBs the flush returned before resuming. The flush may still be
in flight when the client sends the command, and DPBs returned after the
requeue would be lost again, so wait for it first. The flush is sent from
the event handler without re-arming flush_completion, unlike the other
flush paths, so do that too; otherwise the wait could return on a stale
completion. The wait drops the instance lock and a stop or another
command may wait for the same flush, so wake all waiters and check the
state again afterwards.

A DPB is of no interest to the client, so just mark it as returned
instead of recording the frame data the firmware sent along, which would
be passed back to it with the requeued buffer.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c          | 17 +++++++++++++++++
 drivers/media/platform/qcom/iris/iris_buffer.h          |  1 +
 .../media/platform/qcom/iris/iris_hfi_gen1_response.c   | 12 +++++++++---
 drivers/media/platform/qcom/iris/iris_vdec.c            | 16 ++++++++++++++++
 4 files changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index 3587626f97ae..c98ab7c6a312 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -620,6 +620,23 @@ int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffe
 	return ret;
 }
 
+int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type)
+{
+	struct iris_buffer *buffer;
+	int ret;
+
+	list_for_each_entry(buffer, &inst->buffers[buffer_type].list, list) {
+		if (buffer->attr & (BUF_ATTR_PENDING_RELEASE | BUF_ATTR_QUEUED))
+			continue;
+
+		ret = iris_queue_buffer(inst, buffer);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane)
 {
 	struct iris_buffer *buffer, *next;
diff --git a/drivers/media/platform/qcom/iris/iris_buffer.h b/drivers/media/platform/qcom/iris/iris_buffer.h
index 47bc8cf225f2..b969edbe530e 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_buffer.h
@@ -112,6 +112,7 @@ void iris_get_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_create_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_buffers(struct iris_inst *inst, u32 plane);
 int iris_queue_internal_deferred_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
+int iris_queue_dequeued_internal_buffers(struct iris_inst *inst, enum iris_buffer_type buffer_type);
 void iris_destroy_internal_buffer(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_retire_dpb(struct iris_inst *inst, struct iris_buffer *buffer);
 void iris_free_retired_dpbs(struct iris_inst *inst);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index b6235bf2f14e..4e7eca65f0b9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -204,13 +204,14 @@ static void iris_hfi_gen1_event_seq_changed(struct iris_inst *inst,
 	iris_hfi_gen1_read_changed_params(inst, pkt);
 
 	if (inst->state != IRIS_INST_ERROR && !(inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)) {
-
 		flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
 		flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
 		flush_pkt.shdr.session_id = inst->session_id;
 		flush_pkt.flush_type = HFI_FLUSH_OUTPUT;
-		if (!iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size))
+		if (!iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size)) {
+			reinit_completion(&inst->flush_completion);
 			inst->flush_responses_pending++;
+		}
 	}
 
 	iris_vdec_src_change(inst);
@@ -467,6 +468,11 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 	if (!found)
 		goto error;
 
+	if (buf->type == BUF_DPB) {
+		buf->attr &= ~BUF_ATTR_QUEUED;
+		return;
+	}
+
 	buf->data_offset = offset;
 	buf->data_size = filled_len;
 
@@ -741,7 +747,7 @@ static void iris_hfi_gen1_handle_response(struct iris_core *core, void *response
 
 			if (pkt_info->pkt == HFI_MSG_SESSION_FLUSH) {
 				if (!(--inst->flush_responses_pending))
-					complete(&inst->flush_completion);
+					complete_all(&inst->flush_completion);
 			} else {
 				complete(&inst->completion);
 			}
diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index b7e9b3c98775..ab1b351c4ee3 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -553,6 +553,22 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
 
 	if (inst->sub_state & IRIS_INST_SUB_DRC &&
 	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
+		if (inst->flush_responses_pending) {
+			ret = iris_wait_for_session_response(inst, true);
+			if (ret)
+				return ret;
+
+			if (!iris_drc_pending(inst) || inst->state == IRIS_INST_INIT ||
+			    inst->state == IRIS_INST_ERROR)
+				return -EBUSY;
+		}
+
+		if (inst->state == IRIS_INST_STREAMING) {
+			ret = iris_queue_dequeued_internal_buffers(inst, BUF_DPB);
+			if (ret)
+				return ret;
+		}
+
 		vb2_clear_last_buffer_dequeued(dst_vq);
 		clear_sub_state = IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST;
 

-- 
2.47.3

