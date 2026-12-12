Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087318;
	b=p9Kw2zE70RpQmqfl4YfhU1KjCzrFWzSDv2B4ZqZot5yBf9O/l8Mr4g2F9IAjTzCukpHY
	 oqrFe6PK1Hsn/4KxxNxF4v600MkeUlx69dWm14woPIb5wfGmgn0BjmaGoR+rJNm3fKW8w
	 1EGd3Mbg6NEMBgc4jIdDnpsxLWFSoXvKxHmOXkiRs8okgTbwc93DmP+1ZuonrPDWYvLrq
	 mGOuH74bejRL+pVZBQXVZXALVGThqT8abfNcaqQLEH7DZuyacLM0nvDTU5gmZX16cLNLL
	 cdH1OFJCyHI7dqAPGQtlXHnpzWsgWYSApqb27FG/DkYPsGq7vUL6gUj5w2C7N14BoZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
	b=KageCCnt85te0IKK1KE8oeMP+hwDCroDcJu9ceV46D2nTDial9wLkMOxFraSFIbcbE1Q
	 2lBZ0dmsuI98Va5i0d6t/DFLtTrwGrqBQsRRGdETRUPCcE/AAZA4CiECrh4St42TAbZLB
	 Hgz5n013sNOc21ZpN1zzSJ7OXcDVYF3PETsDQWdVgXvVr1uOGqg3fJrlRAO8xnGVkjBTK
	 8LqWtnbdp5jcspgfgwBIwIx/Up8sCgy1PgUqL0pgoQgmhiKteITEd9wOv0fauAGLNp4ew
	 XltF6YdilX+oyiaybV4JtHH9EVU+R8Zh5H89nbzqApqOSJcRuvyRXJwYUGv1uK784Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/CLIIZQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6lmaz1b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8BC606A327
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8BC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/CLIIZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6lmaz1b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58dfi3806726
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xv8TG0iUhrJfy4m9MLTXKY
	IGF+Efv1C/4Tl0tR+daws=; b=b/CLIIZQDq77emWw517ZhOLDoPwAnJ5Az+Uzgn
	AEK8NRiog7N4bUnlbyEPUXZJukPgKJWe9drtDtkfZv0mhcnsB6qzhNQUCC3JBW6f
	enw9pCOwmN3VYvGjnuDR0umGsZ1QGOd+XUlfgCpR8DU+liJfZbx5KJxOtoybQLkn
	496nkGOcM+0Tc4q87pWnXkNRX3rNnUpU/3PQ3yZuyO24PluAkad+I6QQVHRev0LN
	0ftOUegv2ClqJrwXZ/VvD6maSOSaC1kKXeRpXwouTAJZEsUHgR7lCgnZ7tao5x8k
	FL6fWkyZGnQQnjZIqfFXQO8HF25KAMmcSjpXl9JhU6h1KUkA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk60w16-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 14:55:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1539909a91.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 06:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087315; x=1797692115; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
        b=J6lmaz1bGzhnHs+Ovbi/Uft+qHaHdoi3jMV6MKvg0X2TTC3YQr56TslalPx5IGp967
         aRIDI8X0EI0TlmzacqHy4j2tstilSWu/Pa5qJEG5x6qSclEjfiJ+/a71XxI1B+IuGhOM
         hFDR7FuctwcFSLP+vCt+ss1O9R8JUdyiP6ZvCXlFe8hnSE/iQgvi9maf6vSwz9Nky3ZS
         XPzmBwqHPFjkZ+nB+8YrcHSk2PtyQAh7Xsu97Tm1idQ6MpscCx5M7g2EDLi+AlgygY28
         4I6qs2SmEfJKc+6UMHTZXmeXA1EuFdvl4cNl5ZFhTX7tp8vbreapjtOu612m6cg+GlpH
         RcUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087315; x=1797692115;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xv8TG0iUhrJfy4m9MLTXKYIGF+Efv1C/4Tl0tR+daws=;
        b=wtqk1NtSB+TwVISx8licH7IuQIv2RQHnjUybjyYfapfbk8MZYrpOa97EX5dO3eVHpy
         mDTwUjXoqJKUOnGs1MobUMsnih3MAXy7AWhCA8iwpnwYWL8+I2yo/vOYr3iygMKjY4CP
         qx52hwPoPpYPFbeqERJ1I2mlKQZeTlz+B8D8upsqMQANQSXsQXm/lu9sKi0lOv2RdCrh
         GpUN2N81VvAzMARjs6e+hLBmMu8suFK6I2RnFEAhOgclqZtvEjcmmrA/aII2uCSJzj/Q
         kBG78WKxq0lfowTBZJk4RYu6IDE4Aelq/RS6ZPK0xsSpWg9hPYDhTIMdMWABlV6ujCk5
         VMLw==
X-Forwarded-Encrypted: i=1; AL+hErF1ESMt62JgwewR2lLUbhQhIC2i6O3LeC7BWB67PofWlwUpwZRFvg1TrgaOwpae3qXoGKspeVoKMxSuJkDG@vger.kernel.org
X-Gm-Message-State: AB4q+uGz7mGn1Fd1wA0Dd0fEEQsN+XAgiUE7cwnZVd1epK+BsBMgLnOm
	Nv7NOji+TkCOKDIcQSW78YwHFwnjobLqfMtwYhyer6zJp1GkFjJCodWiC9Tshd31gO2YA+MFWiy
	dDZB6NF+cbtSZia4Kc8Ho9MXKQIqXt2Fx8TYg9DUlK6995JeNxSXQuifAhmXpOe00Oo2PisIRot
	YY
X-Gm-Gg: AZFdTZfsjKXnq9/3qvjVJtX42dpfG+zCqw6f96axc2vPZMZ8LtnVC/ySsl3ZFniVpYN
	ocHvkOvtYkGF9dBLlyrE604RkaylvqjRtG9+Mgd44t47LBFnBIVGkYA44yJIfM9f2HwNviOaGOS
	E4mXXGs31PDWaf/35iU1DwY2OEo4b+Qz9rcoFQYCTVf/1XeQYZ4GGnvHsYfCMaoX5C8UjYd5jl+
	1vsZczBE14pt8/7/dPlqepj9C1Sj6PpMLBQ8S2pp9BAiiuSxfZWa+QzDOgS22J2wnomkHgy5KSZ
	rwTKO9udjDujllpkZxft3EOZz4WNZKcKvdt5gMdODBF1KfR1VIGbxrUKZ6YZbZq+UgpgPe+nG44
	spT1JADSMgdj6Z1CvVx1EM2m06p2EHYpXyLvkAIyCNtuOZEkWTmjPg+0QC3NgVWruAO342Ifb7N
	VWuw==
X-Received: by 2002:a17:90b:3b4b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8e06e309bmr1351420a91.48.1797087315469;
        Sat, 12 Dec 2026 06:55:15 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b8e06e309bmr1351400a91.48.1797087314925;
        Sat, 12 Dec 2026 06:55:14 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:14 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH v3 0/3] soundwire: qcom: force runtime suspend across
 system sleep
Date: Sat, 12 Dec 2026 20:25:03 +0530
Message-Id: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEdgHWsC/4XNwQ6CMAwG4FcxO1tCx5joyfcwHiYUWQIMVkQJ4
 d0dnDxovDT9m/brLJi8JRan3Sw8jZata0NI9juRV6a9E9giZCFjqRFRQp+7BvjpgSceKLQ1UQe
 kJCpV6CPlNxFuO0+lfW3u5RpyZXlwftrejLhO/4kjAoLRaLKk1OqQFmfHHPUPU4f1JgpFrPAoP
 7Ak/oVJiEGVOjWZzjJMvmHLsrwBgow40w4BAAA=
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=3224;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=cUUlwMemdRPp64LQuFRAATxkytOZbh8xesq/bT/E9u8=;
 b=hMqqw4FBtmWBoL8KVBeZhTAcIOK3k+AZHunjrXreetIjWPAPb9009Ez/bZfQHMmN10xXw82cc
 MSxBaVI4r3bCFXk+Lf/hXLybmridKzD6Bw6RUsK6IaeU98lOjkXVA9s
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX7oEzGTTsYJdp
 7DW5WKz/F9QD3IMTTQ9YzAWoHkuu2s3r2ZpD63RpH33dqf6tt+ruK5h3UHRGXwa+abT0f4yYDuw
 e5Rreg1ETAdieuKjNbGrE+ynkAeVpFTPe5J+w8Vnc7eQUwzC+dw+8LNzA5O7Qb2+7ESHptQDNTB
 6z5nTFCAbQxWYqQanlqqf/+ro3DgCzE2c/pJqBt1XxOFAZmCLOpQlLupau2mjUamj/3D6NVRJZx
 ij2KS/pgL0i6RC/8Vu0lfYV80P5WVnex/TO+8lUaRSc4AGAXMGBnOfBNr6FfBSFrM+X55RrXaOo
 gka0ftG1/GN31Z0G1CX3f9cWpiW0z2geSb2YUhym110tHkoT8iwIRqe8S/zgjNp/XCvXPEks+po
 9/149Clewby0eXTh5ds4s1BfrWbGl/025xRdqD02HppXDAq6cnDjQ4nKJyzd5MUZP3faJKKbHxM
 DyH60UcAlDnlAyk/tNQ==
X-Proofpoint-GUID: EeKWaiwofw2rsHE0R_5ZSmF3WAbuGYjb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfXw1NkDNrmmqvT
 oJxZIP3HrydGSeb5MtRhsiMGa+RybMiH8aCdeGfK1CWKjk3yiVhMOQiEMG5Sx905iZELLcbsb2D
 D1wPKTMB/uO3DjKtsW3qrAeVqFJDsVM=
X-Proofpoint-ORIG-GUID: EeKWaiwofw2rsHE0R_5ZSmF3WAbuGYjb
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1d6054 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=aC53tySuYqYypJ-LUGwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120059

The qcom SoundWire controller only has runtime PM callbacks. When
system suspend starts while the controller is runtime active, it stays
active for the whole suspend, so the bus clock and hclk keep running.
On Glymur CRD this keeps CX and DDR from collapsing in s2idle.

Patch 1 moves the PM ops to the current macros. Patch 2 fixes a wake
IRQ that gets masked during system sleep and then stays masked while
the controller is runtime suspended. Patch 3 forces the controller into
runtime suspend at system suspend, but only when the bus supports clock
stop and no stream is set up. The no clock stop path is not changed.

Tested on Glymur CRD with next-20261210. The WSA884x speakers are on
two controllers, and swr2 and swr1 are a multi-master primary and
dependent:
- s2idle entered within the autosuspend delay after playback: the
  speaker controllers stop the bus clock and gate hclk, and playback
  works after resume.
- s2idle entered during playback: the speaker controllers are left
  running, and playback works after resume.
- s2idle entered with the speaker controllers runtime suspended: no
  change.
- In each case the primary is forced into runtime suspend and the
  dependent follows it. On resume the dependent comes back first, and
  both runtime suspend again afterwards.

Patch 2 is not tested, and the problem it fixes was not reproduced, as
the Glymur DT gives no controller a wake IRQ. With swr2's wake IRQ
added for a local test, it never fired: the WCD9378 uses simple clock
stop and does not enable wakes. Sashiko reported the problem in its
review of v2, and the fix was written with Claude, an AI coding
assistant.

---
Changes in v3:
- Add patch 2, unmasking the wake IRQ in system resume when the
  controller is runtime suspended, as a wake during system sleep only
  masks it (Sashiko)
- Rebase on next-20261210. In patch 3, leave the bus checks out for a
  multi-master dependent, which has no bus of its own, and only force it
  into runtime suspend if its primary was
- Link to v2: https://lore.kernel.org/r/20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com

Changes in v2:
- Add a patch moving to the current PM macros (Sashiko)
- Only force runtime suspend when the bus supports clock stop and no
  stream is set up, as the no clock stop resume path and set up
  streams are not re-initialized after a forced suspend (Sashiko)
- Leave a controller that is already runtime suspended alone, instead
  of disabling runtime PM for it early (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261112-qcom-swr-system-sleep-v1-1-a61a83f6475d@oss.qualcomm.com

---
Gopi Chandra Sekhar Reddy Kanala (3):
      soundwire: qcom: use the current PM macros
      soundwire: qcom: unmask a wake IRQ masked during system sleep
      soundwire: qcom: force runtime suspend across system sleep

 drivers/soundwire/qcom.c | 62 ++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 4 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261112-qcom-swr-system-sleep-e42144d69ecb

Best regards,
-- 
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

