Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025228;
	b=pEtOks0PeXf25vneHXjkM0w4htfUzeK9iyDDq0+5kSmKG3GTQoamKGJRCm+SGR5DHLMG
	 GsvJcVlbmGtYW2RAbmso+jlPPZkaiYaCmppkjDbUBbYBJjZwXKCbtWVLG9P5W8Q27HaOe
	 uKzJkyKeAX2bsC6kDL/ZrXMpvUtdVLLACGpBK6KstPiyWNB/PMiNFpsUV27La6t6NltOX
	 3cS5aXdDT4PkwIVqUvlGsrFl8hThkftaXS4vosfwq/9WUMUgj6aeGmzYl22jPwtaewwZB
	 ZLI9C7MAgEmXqrziI0hKDdoI3YSGE66Q5DAESj+JlG9JMydpaUoTC0aOvaghxg50cqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEwK/gKWChM=;
	b=yS8uv/w3gsFlv+ttoBBU2awsOT75gE4LIfrLndXo/HKJR7qG7U+ec0tOHs6PDaMXnpq6
	 rsAp0GZD6jER/9KIablHli3Yu/6itaxYqzgV5ZZT6McSghTxe7EzgUx94jHNZCWcCPXff
	 xp2HFeVIFZ4Sre7IoKB96HPsQJT+GXyNNDHEcp+/Bc0WbjQ6Sn1W0Z85aB3b5q33BbwxN
	 eVKidD5jRA+35tUjIOJAE3N7TE/ldnLzzwNWjCPofJ//gabAap1VZfsDRc9YgRu3A0XfQ
	 Bo3XctbvgXHCKTzWbV0Ts9kIK/e7MjvHiNqnie3ije6R2hvwS47INwSHilZRj6Gz1yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLBGqnQW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLtV6sUf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964B8606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLBGqnQW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLtV6sUf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GN2a2039637
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEw
	K/gKWChM=; b=oLBGqnQWydVMYkSZJPYIOUTkxAThwKQnlQdXa39HeV5JvgQdHk6
	If2QAU+P1W1PLeqY+DtEA7cYYRFtkZBUhBilzLPDKVIP4OjdI/nF9OtCwOzE6qWu
	vht3MYLBsgnhi40+FujJJPJ1i3/K3o9uNSnXKKiMZKAhAdEhuHgDb6vpI9mJmXIi
	b7JEeIpkXzsxTmyJqx/04/P4mzqc/5SMWIX0Ba/pN8uS3YLAwRMouOUzv7pKcYk3
	WM++V6Bz34x68gXM/wgvtsYp9nrpXbWvbVZBgnIs27ggnplzWQUrTt4LgR+pS6Xr
	DZ16vhoKw+QKbuNEpMGZ6hfsAo5Ju3fSk4Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurjbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:53:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso10126092eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025226; x=1796630026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEwK/gKWChM=;
        b=XLtV6sUftIpcJWCAybQXCvv9ad4HZYhj4adId9s/AWitXTcIgpV9rON0kYdJ+tzVAI
         m7bDPgEvT0SXAGfbeHo0qBx3SeXmqCNSj5gbT8sR0qJn6N6CZ24J2Lr/WCqR7kZ/Ap8j
         WH6KiSVXm7wVXHg5hjRaQu6Nmzne/9hBnbpzs9cZZ4HsDBATN8wH6a2+VpQ/deo0O9FO
         9wFlJPInMynTWDnzlnd5CVqHzWqxBKiADHxMRsAlyqDroj9iNiisGBv1RTA3ClXEimqG
         azZqeFuvz4KO4AtswU/JEsM2uEibmkZ4NU5U8ybiU9beJC7NhraMA94o7EJMZqEs6sEe
         tb+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025226; x=1796630026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSiV1OKr6YUN7IM21nGhurLagPz8N4x8nEwK/gKWChM=;
        b=Gf641/3I3L8WvrcRixKPgK41IAh+DcYSiTm5VVA6Fo7vHnEEAZcs2xzgyrZuwPUvkD
         oi8uf4FPhdVOaadXmCzr5EsDBdn4eQHLam//saR2ZDGuU5zhnjZS+TZ1F0LXLOGxAZ2W
         5kUjYhNQvh3ju55Ir1LVmilWA6TARA1nb0f5ZXKjR7gHKWfj7o+faKTRg8RUkoqTDZyi
         JYqoXceV4XKF9l5IUwqijFIO2iDWW3exRHmcXkKB5sh39cAl4fdGVDJ7044hWiQgCYup
         nwQHIiItzlc8j4zN1VKvPOEU+T9ZCan7Wr7qShLv1KF7WPDpheHkcN/J5VmoFiiM0Uwj
         KjrQ==
X-Forwarded-Encrypted: i=1; AL+hErETCpKZcKCQqzX9j0I0Nqi12H3H6VJxESh94xkGaaKJ12aieaGmuBQNhG2PhbV6yJmwDWzs0mUTFHZ+le4j@vger.kernel.org
X-Gm-Message-State: APuU4Z9dCkuVFOEqOma5J232Iy0VgkQd0S4eSbg/Oxb6OUZ502yqhB5Z
	Ry0rti4pT3pJiqNTRihT9YM+r5ggfRroPZBQyyP0hvdpbG8/qDpM31+Zw5YvPDUKpSXxKsT/Ntw
	sJMaQz8SRpNIlrN/Fr33GTo8WRtl6bWDq+YdczuB94V9ezQ/87qiB1p7sNCW6ECn+t1W1
X-Gm-Gg: AZFdTZcIoX3yfA8IMqaUCqlFLUUHylos4qjGJ0WoifHP82iNUUw6gAFTsE6DdaOcVxf
	WI67OYWT3zcP7gd3k/XJnslMO9pwkC55tmZZYA7yJHJ9OJLIDCfKoew+lTMXY8XI5Gs5wzqHS4K
	ZIp/ilsuqQvctnWAnGV1vhhYItA3DMkQNMkBuYjVXedasz470OI7twSaPRso0Ae33YDNTxkvqBm
	l8pHVfHb+SPHS0XlLhZA85/u5Lq62tTVaTwlBSeX3gD85bBukWe/Jqaaj6bJd1t3NEXHqZ3nDjR
	jNvCeGCRQsdINbjojZ95s/sHVW6HhfzVEwpTv5gqjXckE3rtqo4Ot/fQWbzQxv4Ti3dkc8vJELo
	ToT0FHEUWfMhVsa2TK9VQFCq8o+li60LLwcruckeupjkwYJfq/UxSai2trXKDrrVsKH2jVE1JU8
	eprbhPCv7GTRqrPH46Lml0Ka+7bM5+Pc1k
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr20440333eec.5.1796025226166;
        Sun, 29 Nov 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a05:7300:6da7:b0:384:5885:2f81 with SMTP id 5a478bee46e88-3856c0c7c06mr20440303eec.5.1796025225629;
        Sun, 29 Nov 2026 23:53:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm19865156eec.4.2026.11.29.23.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:53:45 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
Date: Mon, 30 Nov 2026 15:53:30 +0800
Message-ID: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: P-4NNhz_x4KwMxHBXC07M0APVYo0rXYw
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d2b8a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=G7n33azJLpTFfIg68gsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfXyREvoMzuVHTv
 IcfgfJwLAbjrDtv6Uspn/OhlicvGiMEf/+sIfS+DfbcZwXParDhRITycwjIv5rzZxHOEtWJ6+DU
 RtPkgwcrUo9tfbY1wWlBC91flNmeI8eb9MabaYZz+eZi7jy2Tw79CrUZsK9madA/XP33Y1xgk+k
 N36QBHURsf6qCuipLQo6TusR0fEBTN+g6Zkc053Ag75JlEMsf4zqdmf/ZdePye48Bj7mTy7N+TJ
 lImRZ8qywLVNKPJMtW8vZKU1kbL1kxHENlWd3Pmr2KCkVwwYoCKI516D9bER7TrkEBEJdNqziYC
 YrJNXh+ixEpQvsF/98WwpdOtXkQ1TcbAjMHKxTjHnMsuNCBv8qbogkNGurKZvlO+dnK2BT5uyNT
 jWcoKg8gvwixGFtepiefRN8aaDQaghfQpusoS3Ow7oZC3Ps7bTSKVGBMR8MiCpkW/tNVy7ceWVT
 Bh8KFPNV+W7+eZHR93Q==
X-Proofpoint-ORIG-GUID: P-4NNhz_x4KwMxHBXC07M0APVYo0rXYw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX7GwK2Ugz48XU
 5TobFqzX+5xsvRKMyYj5jCurdjZpDFZ+XL9E59g59xAM5sEuSK672xNPEPoPOQvgCxDsC40cV36
 TtagkOTbV7hErs9TUBfoawqcFKtaGtk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

On Qualcomm Nord, audio does not come back after an ADSP restart
(echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
two separate problems:

 - The sound card takes 5 seconds to come back. The q6apm GPR service
   probes about 0.5 ms after remoteproc reports the DSP up, which is
   too early for SPF. SPF drops the command without replying, and
   apm_probe() waits out the 5 second command timeout before the card
   can bind. If the card binds earlier than that, its shared memory map
   times out and the card fails to come up.

 - Once the card is back, playback fails:

     pcm1681 0-004c: Failed to enable sck: -6

   The q6prm clock controller is a child of the q6prm GPR device, so it
   is unregistered when the DSP stops. Its consumers stay bound, and
   their clk handles are left pointing at clk_nodrv_ops. In addition,
   the DSP forgets every clock request and vote when it stops, so
   clocks that consumers held prepared across the restart are no
   longer running.

Patch 1 polls SPF with a short per-command timeout before q6apm
registers its component.

Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
can mark them lost and request them again. On its own, it does not
change behaviour.

Patch 3 makes q6prm keep the clock controller device across DSP
restarts, parented to the remoteproc platform device, and calls the
new helpers from its probe and remove functions. No DT or binding
changes are needed.

Changes for v2:
- Rebase on next-20261127
- Patch 3: Explain in the commit message why correcting the fw_devlink
  supplier of the clock consumers does not help (Srini)
- Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  ASoC: qcom: q6apm: Wait for SPF to be ready before registering
  ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
  ASoC: qcom: q6prm: Keep the clock controller across DSP restarts

 sound/soc/qcom/Kconfig                    |   1 +
 sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
 sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
 5 files changed, 350 insertions(+), 40 deletions(-)

-- 
2.43.0

