Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330299;
	b=e3CVcl76taVhJpCGWDL7HWP/a1fGM9xCmKKiMOKGHxlB8nA8NeSJ0SaQrlBF2fUQKObv
	 vTJFwFvcI2ijmLsRDXajeRc42a6MZ044XpmUgootdXrVIGrYrYxPrQpONap5w1H6z8OGa
	 uLO6PWw6eARUF0E8b4W0BTWzDMH2KEk2OcO4zSZQDjSjBcQyY+BPWzJZAGIAzcKMpQdLH
	 xMTa7ZeWTuVqABAC51CbpiTTGdCn7mnrtcEvt9QWBpB5DKxN/AC7HN44FVL5RCGy10Pk5
	 DY9ffbO8OAB1IYCPxNBuUw8b9Hq4/3es+Qwqsfe98hwmiGJbPpyJZARpSHDwHGOhs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vSsNBihIpiFPaUfNltnszfw7cOQpWdJW/MkLEGclUxA=;
	b=rH1L/1LDFxHKzlFKJUzXPmRhTiTt1zkSZZGhp8L8pMWJk97twf+gUB9UvVf8DP0jv1Ex
	 BLLv+5EcBKl3wdXIM2fT7n8gwXikJawvjNRKcWJcHf8PW9IioqTKiCyUzfig+OgbjcVoa
	 azfdPIH0yAO1r0uxmcxOdoCkN2RI3dPm0Mw1MiXJZ0SaEGOHj9/oOWekaPEDk4QJO+gCO
	 i5JebgmiKBZJdV8jrYww4wgq5iSY4OtY28cSan0qxTyJ0IY05lx2DCfKbPcicR3z0hNfO
	 XnlAPFGKX7vHfqgARXq7rja8PbbX7aV194qcHfrjn6cVDxgchmZUFsB3InHV/gFwZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hbWo3xQ5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PjHU9w8I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BD5606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BD5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hbWo3xQ5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PjHU9w8I
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7ckhj3917485
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:24:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vSsNBihIpiFPaUfNltnszf
	w7cOQpWdJW/MkLEGclUxA=; b=hbWo3xQ5Spm+h8GIiLb4EQ8b0CFD7e56ooNxYa
	hTn2M/Pwa8IKZpxOltdV47dqSR3CsAzkOtTHxzIyo3bdNY9TTsuidOeDwAE5Iyci
	IVVeXL0sGqlY/dK+0XgKh55cU9tig7mRRHHdSnNVEqeO/oqK7lmtS3RBOQCi/C0E
	RsMGD4iUcN/X4Y1Zg3ilI7S0MRK0Zh6cN0xPxj3+0IWPl1xuYFup8PVloTw/qL4r
	yIyUpK/mRJ2pgn9sM6rVsjlLKeODbAtwg59plPWCDN7oeZf5pYXL1q46McOE0wkH
	JVJ2UWmcKNxrsY6MY2N6v2KfUDzOiEtUYnkt85pHZLbaJ87A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrscw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:24:57 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so11017271cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330297; x=1797935097; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vSsNBihIpiFPaUfNltnszfw7cOQpWdJW/MkLEGclUxA=;
        b=PjHU9w8IqbdxhlvfupPQbTG9NUHd7iR/8L8gYS9YpwnFbSRrW7AhLBvwPDURKrOrhC
         OqZsIQLL6Q4SnRZJtnwoJe6oSix8G6VxEvf9BABh4SEdnpGRurugZSi7aNOExCHKVId/
         suhX50WZv9/0sA+nMZEU6IlADY/bdt14zHZ6HZw5CX0weAXfuj4ARaf2vkCoPe5TmbO5
         O/49wlyLjIn7S5jsJfKRTII/AZyblsvi2KLgd1H9KKzsDvn5CRoRowBMw1iZ8Fae1Hgo
         PhAdriC3TtT/5+dyAuif4art/stl1zGIDy1SBzCbAvMWZFnSuTTBr16ao6LzhrO5wPvd
         valA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330297; x=1797935097;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vSsNBihIpiFPaUfNltnszfw7cOQpWdJW/MkLEGclUxA=;
        b=ffyFNhhv8k+5F4895A27Q7srgAXdIHC77R9if5OdlcAC+S5fOIxQ2hg3vUfsrhGsnu
         4OLv+tqCIEtDpb+GJe49sZBLiWXukGgcYc18wKcZIYuWKbK8ZRgMTIXYeEXYum1zvh7F
         DvtxvvIFKAGvA7VXgiVwabILtJc2MgiKgf7Lb7eMkzaSCVVPQQ3D3+RrucTq5mbpoGJs
         f3Xk6FKwFIUnZA1N9IRVgQbzhnF2iqgGNiWm7b7FQviMrRhb4HyZuQEAwp3650wuefe6
         e7MdXC84CvGYDc4iTGHth2DDCe1/LJfGk0HnLIIDFQrVWE88bKKCISkp7eL7q10N//cJ
         KrtQ==
X-Forwarded-Encrypted: i=1; AL+hErGs8TM+qNwQlJhO/TDzF/II/r+dFtddnm4PnKKwXP8T2ceNtIFZ+Zq8m7pHSbQPBsX+qmhE5j01QVfPYlXo@vger.kernel.org
X-Gm-Message-State: APuU4Z9bJvt5kXvIdaQiJ+tYYrGtZPTtiqdxprFrcWsvUnkD0/mxGSSR
	a96znTdJIYcg+xwOhBj7aOjxtxMVUBBQGPn8kC3HzhTQrHg1S0g9/uuaM9PWyJzKAnuAvMgNOfj
	UhUFOgiicFsSQA5idiyhwWY0vbuPGixGitvVI4ZFJUjCZKhgx95kJQK56b8WMx1RdnYPX
X-Gm-Gg: AZFdTZdMLJn2phjHiQPEL+jrYcNW2tHnMahU/1YjCgPBTLkn2I757VxUvZ4ANiMF1uA
	LToUaiPRQecepgkGFKjHCMbrcAJw4qerXW2IaTdXrys/pmdjCOgf94L/w94CnolopZsIUrwca2U
	OsvDAajOScG/Sb/6HOUFC1Mn7BJqT1OCJ2YNVcrWlnE17d/lQFZA03zZGRdn0N7WANQasdJqfqz
	U54DWBRSYnYyY49L2bRLOhfg+Y1QFqU6WNJ8uJNaXXuk6C47tPCjF2h50T1GUEjl/o1ABfXC9Kz
	SOn2awuPTJInfltLKAogFlkEz6JLP6kjwkJei/mwm6WqtTYzbuq/WqND0hKJAFxLpjRw7sl4EX+
	puDWBv0iB48kz+ODSI77VcNozaA9W8zNC0WwGVl4/t4nzlu1zjWuVTGeUGZGOyedLSXx0E4tqmU
	BEMIRloyY0XCaIF3Qqde3qt4d3Ookg7z37hHCE7eFlfH6H69n6ipewSOpLdzlG7PrusHAQbFVcA
	Ji3Z96WAr9us5/TZeIlrXYjDuwoGnLYLZqALyc=
X-Received: by 2002:a05:622a:3d0:b0:535:a5fb:67f6 with SMTP id d75a77b69052e-55eab5d4566mr170213131cf.66.1797330296441;
        Tue, 15 Dec 2026 02:24:56 -0800 (PST)
X-Received: by 2002:a05:622a:3d0:b0:535:a5fb:67f6 with SMTP id d75a77b69052e-55eab5d4566mr170212821cf.66.1797330295940;
        Tue, 15 Dec 2026 02:24:55 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:24:54 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v5 00/15] media: qcom: camss: Report the hardware SOF
 timestamp
Date: Tue, 15 Dec 2026 11:24:51 +0100
Message-Id: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHMVIWsC/3XPzW7CMAzA8VdBOS8ocfOxcNp7IA5J7NFIlLK6l
 E2o707gAkxwsfS35J/ks2AaCrFYLc5ioKlw6fc17MdC5DbutyQL1hagwGkNjcyxY5btSY4sSUH
 wEZMLGES9OAz0XX5v2npTuy089sPfDZ/0dfvambRU0icHiNGhj+GrZ17+HOMu9123rENcuQkeC
 ftMQCXA5GAtmQa9fUM0j4R/JppKkEkuYvjMFPIbwtwJUP8eMZXI4LUCSCYpfEHM83wBEzguq3Y
 BAAA=
X-Change-ID: 20261123-camss-hw-ts-e0297adb69d9
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: vzsC5PL2_glGaLasVscqlG76Bq8YVsY_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX3S/um9CJEwJo
 6Kdl2SEKXLdhSJ0twcQVD4okiaCMVGTgqi4nKvLDeWTmFzVqQ9J9UUcAQNm/OCj4FN3Ql5nUwXM
 gDfCN6Syk24X3u0qPONqLO915gKA90M=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b211579 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VB-iyrmcf7lzKtPexWQA:9 a=Gxmv3f0RyDH6YOl0:21
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX8iFERnx+0Zlr
 T0y7DCmchNTM+4rdQ0ErtHW+j6oysizd3lCMSQIi4pSnMYEw3aHk55b9bIWWdaq9NKoHxho2GE9
 VunsoRYkixqMyDzcl0jKuEqQLUgt5BxZXMHtrJvc7rslUeo4y4mPAgXKivcG0BilbYdOzH2iNyv
 y4dTZbVA+W48m2DW+IdGLKZRZ41tiTcEDIqlm2ZoofaKCGLcdbmB65gmt+zjGnlE5vdvPnLMXeo
 x30o8VW5wGX6g6vAPX4OxSUm/A5JBrsdcssLzSB98h+ZP54v/pO+nSSwhyrspwYzHDDJlu8bEON
 p19nzvlL6BKlcmnMpTwNJcpavUsf/cLxsg8YwCA6fW6Le95oQTIB5m/y6fToLA0KaBLJdHfiUC0
 wt4W54N9lY5B5XeN5tQD5NwlhiIsLGjHvTRF3TiqoQwUXED2l1FtQ/h7a2FF5j9+V5heoj/CT84
 HeHowjnCZCAPviKj6sQ==
X-Proofpoint-ORIG-GUID: vzsC5PL2_glGaLasVscqlG76Bq8YVsY_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

The CAMSS CSID latches the ARM architected counter on every start of
frame. This series uses that time to stamp the captured buffers.

V4L2 defines vb2_buf.timestamp as the time the first data byte was
captured, but CAMSS stamps buffers from the write master done interrupt,
once the frame has finished being written out to memory, which is about
a frame period late. The hardware value is free of interrupt latency and
is directly comparable with CLOCK_MONOTONIC, so it can be correlated
with other timestamped data such as IMU samples.

The CSID gains an operation returning the counter value latched at SOF,
converted to CLOCK_MONOTONIC once in the CSID core and kept for the
frame being captured, implemented on csid-340, csid-gen2, csid-gen3 and
csid-1080. The buffer is then stamped at frame start rather than at
buffer done, which also takes the VFE reading back the address the write
master is filling to tell which buffer that frame belongs to, and the
queue reports the new source as V4L2_BUF_FLAG_TSTAMP_SRC_SOE. Reading
the latched time at buffer done instead would be late enough to be
wrong: with two frames in flight the done interrupt can land after the
next start of frame.

The last two patches, for CSID 1080 and VFE 1080 (Kaanapali), are
derived from the hardware documentation and untested, no board being
available to me, so they come last and can be dropped without affecting
the rest.

Two patches are picked from the timestamp support Bryan shared earlier,
one of them adapted to the operation added here rather than doing its
own conversion.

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

Stamping the buffer at frame start was exercised on QCS8300 (Arduino
VENTUNO Q) with the same sensor, where the write master does report the
address of the frame it is filling: 600 frames at 30 fps with every CPU
kept busy, no repeated timestamp or sequence number and inter-frame
deltas staying within 33.326 to 33.327 ms.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v5:
- Patch 2 fills the frame sync event timestamp with the hardware SOF
  time. The V4L2 core discards it today, the change letting a driver
  provide an event timestamp still comes separately, but the driver then
  needs no further change. The Reviewed-by on patch 2 predates that
  hunk.
- Patches 10 and 11 of v4 squashed into one: the CSID now calls
  vfe_sof_notify() directly rather than through an opaque notify
  callback (Gjorgji), which leaves the two sides naming each other and
  no longer separable without breaking the build.
- New patches 14 and 15: report the SOF timestamp on CSID 1080 and the
  address of the current frame on VFE 1080, so Kaanapali no longer stays
  on the buffer done timestamp (Vijay). Untested, no board available to
  me.
- Patch 10: don't clear the SOF consumer when the VFE line stops. The
  output state check under the output lock already covers the frame
  starts that arrive while the stream is being torn down, and the
  consumer pointer can neither dangle nor come to name another line
  (Gjorgji)
- Patch 10: make the message about a frame starting with no buffer ready
  a debug one, it fires on every frame userspace fails to keep up with
- Patch 10: warn when a frame starts into the second buffer slot while
  the first has never been described, which means that first frame start
  never reached us, rather than describing the wrong buffer (Gjorgji)
- Link to v4: https://lore.kernel.org/r/20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com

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

Loic Poulain (12):
      media: qcom: camss: csid: Add an operation to read the SOF timestamp
      media: qcom: camss: csid-340: Report the hardware SOF timestamp
      media: qcom: camss: csid-gen3: Fix the RDI timestamp controls on Titan 690
      media: qcom: camss: csid-gen3: Report the hardware SOF timestamp
      media: qcom: camss: Timestamp buffers at start of frame
      media: qcom: camss: Tell userspace we're using start-of-frame timestamps
      media: qcom: camss: Stamp the buffer the write master is filling
      media: qcom: camss: vfe-gen3: Report the address of the current frame
      media: qcom: camss: vfe-680: Report the address of the current frame
      media: qcom: camss: vfe-340: Report the address of the current frame
      media: qcom: camss: csid-1080: Report the hardware SOF timestamp
      media: qcom: camss: vfe-1080: Report the address of the current frame

 .../media/platform/qcom/camss/camss-csid-1080.c    |  46 +++++++
 drivers/media/platform/qcom/camss/camss-csid-340.c |  37 +++++-
 .../media/platform/qcom/camss/camss-csid-gen2.c    |  31 +++++
 .../media/platform/qcom/camss/camss-csid-gen3.c    |  44 +++++-
 drivers/media/platform/qcom/camss/camss-csid.c     | 147 ++++++++++++++++++++-
 drivers/media/platform/qcom/camss/camss-csid.h     |  41 +++++-
 drivers/media/platform/qcom/camss/camss-vfe-1080.c |  18 +++
 drivers/media/platform/qcom/camss/camss-vfe-17x.c  |  11 +-
 drivers/media/platform/qcom/camss/camss-vfe-340.c  |  12 ++
 drivers/media/platform/qcom/camss/camss-vfe-680.c  |  15 ++-
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  36 ++++-
 drivers/media/platform/qcom/camss/camss-vfe.c      |  69 +++++++++-
 drivers/media/platform/qcom/camss/camss-vfe.h      |  11 +-
 drivers/media/platform/qcom/camss/camss-video.c    |   2 +
 drivers/media/platform/qcom/camss/camss.c          |  11 ++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 16 files changed, 495 insertions(+), 37 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261123-camss-hw-ts-e0297adb69d9

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

