Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316823;
	b=zsgWp2GBpagV1eEqKXD5RWn9CGcgSSGsWPiAkTWXBskxFHEWPUMXywxsK2rUG6/g/nDZ
	 spqhMf5/222ea1fNHCqxTU38p2xFo9C6CYUJNUHG3Rb5xr+nOnh1Xshs3WyDgzX65VdD4
	 kAu/ELIdNoTD4QejmeL16wnrbvjtS1uUOdLxucFZ6EsnOmFqIf5L1XCm7E780eqOEyuQ1
	 6hqOX4xgtJdPi7/QCH/+kHGJ8N6hbQfCybIOKNN1t6m9SzPiQlgt94Lnd8EOjIdNTtwVv
	 bNyU8v5WCycq+sh7O+GdrkbTcb1jDGlB6zqTo1wvgBn+iQMUH7yf/nTziSirJAP3y7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=877aig/VrSf2rbFOWoLE7hwEjQNLN+K4nU1TWbuU7rw=;
	b=WVr7tBCyldGh5gySWjrNwtQ2giStBuf+ltSG43F1zUjqsE30hSHsLe5m5bd6CsTwZwyj
	 GMfPPoWCFND1sJaaPWo/It6CMGcGdDMCoO7Wve/1zdwfE2vaTEKLLsIyPR4cNGqTqu41Y
	 gvGVwoSI/+4fPlzuDg5UrtkIamCAdSLBiBjwKZ1TQhUry1u++zDeAyadbeDYogiz/MeUt
	 HdBp5Mi8YIZvj6emqGZ3KNK2msSq0zsKqBohea8WzEks9vQfvZHDKqisddr3McewrKOTr
	 sC7qXrnZe3//XiD1ITT2ZSSMLsprWPnYdceQorhqo3uKOupQLQX/y4N36ZwI234zXeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSDrVk3z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IelCw7US;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F9F606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HSDrVk3z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IelCw7US
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmMCV531627
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:53:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=877aig/VrSf2rbFOWoLE7h
	wEjQNLN+K4nU1TWbuU7rw=; b=HSDrVk3z5n7VbedIzNcFJ5VDow0JswofcpylKF
	McvGVKZpi+BaToSqBoevKhFJt9Pqz8EQp4WrXi/476od5z3N1sgpQElwYbxzy/Of
	yVDYX9vCwi5nM7NkIcxIjwMUlqz5riFwB4MNfHFj7bwJ8MCuhYP9eCintNsXaMTi
	UnRzUrD3QFjd5H+BXJUOuExw5iFEqle4AyFrLDVF/updG4l/e16sj7N68UTMoEHi
	Mlo8kTKdgKZiXvA0a2w0aRgHRkCeVdPdEqyDkN9BUmHOf127MopMEmxnQk8M1Bpa
	4mDVr7PgR4ln7s+fBv4/WJQ/ZSbKHYXU8gOcDuQbu6qdtv1Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jnrt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:53:41 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso24705137.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316820; x=1796921620; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=877aig/VrSf2rbFOWoLE7hwEjQNLN+K4nU1TWbuU7rw=;
        b=IelCw7USU0GR/BtuGvzqY1Czf6aH/jf+FutvYT4gtIof5TimVmoS+1AOl2jLKXXVkr
         SbiW4vt+AC/PeU412pBh/jsXOSQYq69lxqPAIN9IwHl9g5I5CZwIqyX00/TkBUGLq4xD
         zAfOzxOwSHstdlXz3VDH0UaMP60c/0a0tyjikHvUy4tKKEhP/MrGN4nRkewGuQWcbbOQ
         kKsk6HCvT42j8hUIXqQkHuRGVQZfbiuug3+15IRStYG5vY6xR3AFra8WMQi8yr9BliFV
         sLC2KNDrPxGfzU0rPR3Xo0DKjXUmuqPMiB09z4rjOTCs/p1QqZRERJAbcdsqcyaxXobe
         s9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316820; x=1796921620;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=877aig/VrSf2rbFOWoLE7hwEjQNLN+K4nU1TWbuU7rw=;
        b=vxu4NzLE6apr5CMl8rPPMqqHokZCwhfn3LQieR51q7B6HBPhtxQ8Z14EWquEkOSMx6
         EmTNV689d5lcfjg3NT2slQFqb6/PBZKp5pbVQS/AugRtHk6mD8rngdcKFHfEUrdwQuVo
         WMJa8ebwr2Q0sK9ldirHsKOuEUwVZhtWugZI/o/0mTAYJ7iOyHfiq+/vo0GmalWLxAgm
         HDkQgAOJq5dSJ0Xi6E+goEeDgUqgwRHh+BkenX5Tz8/4hq4hiOCB1rXJVR/JGVNVPmJP
         9yn3OlLgpYhF8PJt+iLJeeSMjWPgiWzuDxjEr1l86NdI8NxzVk0PaXg2rFnUUmpk3g/a
         JK8A==
X-Forwarded-Encrypted: i=1; AL+hErFXzq3qfPNgSEbB7zULO1V4wWZElOtDXO9LvF8105+jez6uoTFPao0vxA2NDQ5HMWUQpHGWaC3x84TvQXUc@vger.kernel.org
X-Gm-Message-State: APuU4Z+aT9QHLOUXbSeO226ZLDNoSxe6XUNcHiwXG5P3arCwAvOe7aic
	+XBiQ6bexW0G2AMam1a6IfWrdrNYLFgsSx8wL2eMl0eRk/8mOqFzq2cSaIFsViUsBhjvVMwrjAR
	1juI5LCqFredlJrd3JsUc1lE3djBgNEFjUyhoL164Utaz1rOfI6gojWIVyiAhVWN4IuRk0HEClr
	DbWxc=
X-Gm-Gg: AZFdTZcVSGhErvIRrgF13n/fu9EKceGJHE2pG0gurK3T+NYs9lsAxwVRX/3BjSPcd6o
	9T7IoBrIvHbXSEY2XH/YC90MLnBqJJSCv0pk1Jz1Vse1tbCjbrpnh0+uwWeaGYXzjoVPEh9Y9j9
	Q7Cs/+jmUu05fuzaD8tF6s6TNNtG46mD1sxVakbbmOhqmbnBekd5nrlUQ6Pn3r5y33tC6DJy11f
	FTlbYJVhx7Xv+4yTI+emjNSEMV/0hSJP+xFEhWKoDveMiATGYVN26DODjc9wzomuNmqhfdnahFD
	W7UEbJhXuN0ej2oRp7B9GdAuGM1XKXH69dA2Zl65UC9dYV48rXco7rK0qXTNMRu2l7AmH7Byrxj
	uqN3yiyHnHN967O2j4+F2OnLJtKVgjGoZ0BpiX+NvW0AXFiHPywRAwzR/V7qzZ3zfvxaCLZbLYD
	A8iLsYtED4JFuypjuXvbbEshDv5CQH33D27BUhzrKKVfkpxFAx0A/dK7EzzPBCwUjKU9/ezdA7K
	JrCcn6SYw19O9XU99YEwMSEt+8Q
X-Received: by 2002:a05:6102:442a:b0:7d0:5688:f4f3 with SMTP id ada2fe7eead31-7d72b368b6amr27338837137.1.1796316820123;
        Thu, 03 Dec 2026 08:53:40 -0800 (PST)
X-Received: by 2002:a05:6102:442a:b0:7d0:5688:f4f3 with SMTP id ada2fe7eead31-7d72b368b6amr27338807137.1.1796316819561;
        Thu, 03 Dec 2026 08:53:39 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:38 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v4 00/14] media: qcom: camss: Report the hardware SOF
 timestamp
Date: Thu, 03 Dec 2026 17:53:35 +0100
Message-Id: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAI+eEWsC/3XMQQ6CMBCF4auQri2BAVrrynsYF6UdpYlY7SBqC
 He3sIIEN5P8k7xvYITBIbFDMrCAvSPn7zHKXcJMo+9X5M7GZpCByHMouNEtEW/evCOOGSipbS2
 UVSwuHgEv7jNrp3PsxlHnw3fG+3z6bjt9zjMuawHWamGlVkdPlD5f+mZ826bxsInrYUlUawIiA
 aVRVYVlYWX1hyiWhFwTRSSwrIW2am9QmQ1iHMcfSh5w+TMBAAA=
X-Change-ID: 20261123-camss-hw-ts-e0297adb69d9
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b119e95 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZJoVYVWXcryCK-uumSMA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX+EC/ik8tFUC3
 XuW62XcNup8BrX26BAss+aMhwB4OK0+US9YjdX4TrC0gPh4GfWS37Sgc+4eC/Ts9yXS+vaGAg1P
 qsyeb/oOkMYECR5B3vMW8arbIofb9sj6GhBBK9vg54SlQ3zPgO3sKwqTHwhQYw3G8eeo3KQXFSp
 l6TKGXJalAoFRG7fsHrw9cbybmOZYdvO0WBB3sJhlTu+PCI4BTnkRDe5O4zDicCUyaeQ6NS+bnW
 vcY29K9fQ9lbREH98347n5PRlJN4S7XMuR6LWscO2FSJ226R9Mt8Uo2WCHgkOuCLekcVj1RcC7V
 1w0ncZFiHU9lbKvhM1ojTIj/TGgGf4OX5KKf+izahEMoMTwCLYduzigdV2/gSWITR7afEjkwdnQ
 iTNd3zoB6VtALmhlLYngCVi5JYJbEMFUAOAxVSnWPpaDYwoWF1gE86oCTuATkbQN6qSaNfuThnd
 3XoGWmk8AVoy4+lFcRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX7OjBGT9/ksVE
 p7giv3Nlei771wTklqcl09q2R3GVXkD4MuoAeoYOLdDCq7ZyR+xqK9tJnP8mB/6G9+lEVzdNnpF
 1eXk+CaKKdcbfoZY4ggVeEUn8JWL0Tc=
X-Proofpoint-ORIG-GUID: rfvZbO1edIvOKXpFT3mMNP-6uMrrBMMr
X-Proofpoint-GUID: rfvZbO1edIvOKXpFT3mMNP-6uMrrBMMr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The CAMSS CSID latches the ARM architected counter on every start of
frame. This series uses that time to stamp the captured buffers.

V4L2 defines vb2_buf.timestamp as the time the first data byte was
captured, but CAMSS stamps buffers from the write master done interrupt,
once the frame has finished being written out to memory, which is about
a frame period late. The hardware value is free of interrupt latency and
is directly comparable with CLOCK_MONOTONIC, so it can be correlated
with other timestamped data such as IMU samples.

Patch 1 adds a helper to convert a CSID source pad to its port index.
Patch 2 adds a CSID operation for reading the counter latched at SOF,
converts it to CLOCK_MONOTONIC once in the CSID core and keeps it for
the frame being captured. Patches 3 to 7 implement that operation on
csid-340, csid-gen2 and csid-gen3. Patch 8 uses it to stamp the buffers
and patch 9 reports the new source to userspace.

Patches 10 to 14 then stamp the buffer the write master is filling
rather than the one that completes. Reading the latched time at buffer
done is late enough to be wrong, with two frames in flight the done
interrupt can land after the next start of frame.

Patches 4 and 5 are picked from the timestamp support Bryan shared
earlier, with patch 5 adapted to the operation added in patch 2 rather
than doing its own conversion.

Tested on QCM2290 (Arduino UNO Q) with an IMX219 sensor. Over ~1030
consecutive frames at 60 fps, the jitter of the timestamp the CSID
computes, measured as the residual against a least-squares fit of the
frame cadence, against the interrupt time it replaces:

                        hardware SOF    interrupt time
      median                   43 ns            356 ns
      p95                     113 ns           1135 ns
      p99                     139 ns           4901 ns
      max                     181 ns          10680 ns
      rms                      60 ns           1123 ns
      cycle-to-cycle           72 ns           2658 ns

That is 19x tighter in rms and 59x in the worst case, and what is left
is essentially the 52 ns period of the 19.2 MHz counter the value comes
from.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v4:
- New patch 1: add a helper converting a CSID source pad to its port
  index and use it instead of the open coded subtraction (Gjorgji)
- Patch 2: group the SOF sequence number and the SOF timestamp into a
  struct csid_sof and hand a consumer both at once through a single
  csid_get_sof(), replacing csid_get_sof_seq() (Gjorgji)
- Patch 2: document what csid_timestamp_to_monotonic() returns when the
  architected counter isn't driving timekeeping, and note that the
  counter width and rate are kept in the CSID core because every
  revision implementing the latch shares them (Gjorgji)
- New patches 10 to 14: describe the buffer the write master is filling
  at SOF time instead of the one that completes. The write master done
  interrupt can land after the next SOF, in which case the buffer gets
  that later timestamp, and with two frames in flight two buffers can
  end up carrying the same timestamp and sequence number. The CSID now
  hands the frame start to a consumer as it happens, and the VFE reads
  the address the write master is writing to tell which buffer that
  frame belongs to.
- Collected Reviewed-by tags on patches 3 to 5
- Link to v3: https://lore.kernel.org/r/20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com

Changes in v3:
- Dropped the v4l2-event patch and with it the event timestamp. The
  series now only changes the buffer timestamp, and the SOF time is kept
  for the frame being captured rather than put in the frame sync event.
  Reporting it through V4L2_EVENT_FRAME_SYNC needs the core change and a
  decision on the raw-value field asked for in v2, so it comes
  separately.
- New patches 5 and 6: implement the SOF timestamp on csid-gen3. Titan
  690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, so patch 5
  picks the register per SoC before patch 6 reports the value.
- Patch 1: fall back to the interrupt time when the CSID has no usable
  clock snapshot, and keep the first SOF of a stream on that fallback -
  the register update arming the latch is only committed at the frame
  boundary that same SOF signals, so no counter value is captured there.
  As a result the stored timestamp is never 0 and needs no fallback of
  its own.
- Add measured jitter numbers to this cover letter.
- Link to v2: https://lore.kernel.org/r/20261125-camss-hw-ts-v2-0-24c955e43d75@oss.qualcomm.com

Changes in v2:
- Patch 2: read the latched counter through a new csid_hw_ops operation
  and do the conversion once in the CSID core, instead of passing the
  time into csid_sof_event() and open coding the register read in every
  CSI decoder (Bryan).
- New patch 7: report the timestamp source as V4L2_BUF_FLAG_TSTAMP_SRC_SOE
  on the SoCs that can track SOF, rather than leaving the queue
  advertising V4L2_BUF_FLAG_TSTAMP_SRC_EOF.
- Link to v1: https://lore.kernel.org/r/20261123-camss-hw-ts-v1-0-7b62dda6d7a9@oss.qualcomm.com

---
Bryan O'Donoghue (2):
      media: camss: Define timestamp registers for csid-gen2
      media: camss: csid-gen2: Report the hardware SOF timestamp

Gjorgji Rosikopulos (1):
      media: qcom: camss: Add csid pad to port helper

Loic Poulain (11):
      media: qcom: camss: csid: Add an operation to read the SOF timestamp
      media: qcom: camss: csid-340: Report the hardware SOF timestamp
      media: qcom: camss: csid-gen3: Fix the RDI timestamp controls on Titan 690
      media: qcom: camss: csid-gen3: Report the hardware SOF timestamp
      media: qcom: camss: Timestamp buffers at start of frame
      media: qcom: camss: Tell userspace we're using start-of-frame timestamps
      media: qcom: camss: csid: Let a consumer hook into the frame start
      media: qcom: camss: Stamp the buffer the write master is filling
      media: qcom: camss: vfe-gen3: Report the address of the current frame
      media: qcom: camss: vfe-680: Report the address of the current frame
      media: qcom: camss: vfe-340: Report the address of the current frame

 drivers/media/platform/qcom/camss/camss-csid-340.c |  37 +++++-
 .../media/platform/qcom/camss/camss-csid-gen2.c    |  31 +++++
 .../media/platform/qcom/camss/camss-csid-gen3.c    |  44 ++++++-
 drivers/media/platform/qcom/camss/camss-csid.c     | 145 ++++++++++++++++++++-
 drivers/media/platform/qcom/camss/camss-csid.h     |  44 ++++++-
 drivers/media/platform/qcom/camss/camss-vfe-17x.c  |  11 +-
 drivers/media/platform/qcom/camss/camss-vfe-340.c  |  12 ++
 drivers/media/platform/qcom/camss/camss-vfe-680.c  |  15 ++-
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  36 ++++-
 drivers/media/platform/qcom/camss/camss-vfe.c      |  73 ++++++++++-
 drivers/media/platform/qcom/camss/camss-vfe.h      |   4 +-
 drivers/media/platform/qcom/camss/camss-video.c    |   2 +
 drivers/media/platform/qcom/camss/camss.c          |   6 +
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 14 files changed, 424 insertions(+), 37 deletions(-)
---
base-commit: 9bac1a31a7d2c1b9022913e52adffaff63c0784e
change-id: 20261123-camss-hw-ts-e0297adb69d9

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

