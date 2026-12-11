Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985610;
	b=FrPclxNeK0OXthE7TCgBrT6D2wQslqej0wL93HvTZfjdvrkZc5owa6xmiED5lOhot/b/
	 L2A5SJGgrP383QqneTfnrdQmuk85xECOVkmcFxpIj5DdHe6w574/cLN9kNptx4FvLUUxO
	 BBX4f+soxhksEWTPeg5RGFRxuYgWWfEBKoVhiUDHe6svkH/b5hDsGArYJNxsffd/FdUWW
	 w/z70ZWSCv8dWogN+2BKyc8KHSNLOzY61qVh9J+w/L7UiXjU0ZVNBr+HpWumSt2oQbfwP
	 XBN6NoBJeEVHbKz4to+TTtQl3yxuE4iR+Z+c4jLc5UnXI8iRib6SgiwBmSJPWw7/wrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
	b=bYrc9HPqS58V2HIJrTLc6mNm1NANM9vTjjXBaivoM8PHXaN6xTBSfnuWBHWjOIj/3P1V
	 /uiFPTqZaqQHZ/zC7Iq0TwV67m6X0txZgZ0x5TsOSGC7rAEHvCFusHSRQA8xJfnmzwd+9
	 bohYe677EcsfnzrP96J4htqoTsdnixLV+Sjm50XmDl84mA6nLFpAei0BfOOGqgI1j4che
	 wFupV5A3wp3lH5GeVa4SuYpbVEjzHgyIaKr0Urg4q6TL2cpVEXb46Pbj5VVAHdau7uZsd
	 JgTLBvDIKMhBkbXY5Bl8bXE+GRVJ9vYkpnUokfeJOIPStclfd9eZoVVt65l8MwnwX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObuZcPUq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNSvQmVU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103C9606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ObuZcPUq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNSvQmVU
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4xm130732
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06C
	kSKXlP80=; b=ObuZcPUqWv2zl905j0Bir/QS65c7oxOX4693xCg3ispEzgJyceR
	0MArW0XT5i+rKSgx2vQRgwnYQnGoyquSxntGpEWbNFRdPvVECeQ7i78nk7ZoYslk
	EuEmnNoCJNgt/PJ5XtSmG52b9gjumPVjSDJan8P9vLJ7FwdTaWaJABS2l5pWulZe
	0u32X3CCnUNZZY32HLxe0oTDnYPHujUw8oQM1NNgwuvoDSP17dJhja+JJUnDEqFm
	HcDfTIQQbzSJ+uo9X8VYh4QkWVoKXhchaZ+zlEOtye8DDPh12lrkSRE5sXvkthZF
	uhn7nAj9zgu7GzZSkKkDjfxFOlsqe46Gbnw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gwsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:40:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f20addba1so137936085a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985608; x=1797590408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
        b=GNSvQmVUAcvwdcvLKQ+9M+B8DvXZ9/d8GNOdmdQKaKTP7SbSH+kEOqqfLO5VjCYZ0d
         JnWIgH6z86OIUdiphGe/oc8gKnfZi3lEVmT2ErP/o9q339BZvQReh1AOZvFcXVttakDM
         hB3rBxUdaJF1obFidfFNM1/pwWA2kBwtWyYEHNaIT32YB2IOqERgpL8xKonlgkKH9mWW
         j/aTnINpFj7jVcVYR8KgW0eJINI2H6aCaYIDe2L8gOquZoLVZVH8+EDaicgXpWOV5tSz
         5qaF18dGjxg65S8LsJ2ZwnB823ivoHaAAlM/Z//mZNNoIeZ6oAwHtSQ5GEwdzsw6YBYD
         Xd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985608; x=1797590408;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4i9eTLU+Sa6cyMdc8WnZ98+G3YAeMfp06CkSKXlP80=;
        b=hWEqc2SiG+zSzJ0LUBarGHb9Br9uDXx2tGqPiCJq3iuk7G70LrSaCrPzZ2tsaj7y57
         MrfvjYOLzPDHQSxu1aRfxhkNNzfWFO+a9K1hIQGz7r6FK3El1Yy3l1Wh3arS8eTknhR2
         16ocu21IO1+H6Ho039v4SNPVuxjb/5/EEXmmLhR22ZwfDALk9sD6nEkPHtruMMBpDmk7
         Sy2VziUx16Qn9RDkYTIQ8Uekl8Ly5Jk0vKBAJbBgj4TixjwyGkycTa5s+6/ivdGDlLX0
         xcPSYs2yh+ornWCauEu+27qarZ3r8pGnWc6zQpbuE4YedREV5l3jv5HgtTrzLGMmkb4M
         5ALw==
X-Gm-Message-State: APuU4Z93ArrPhjhwrb819t2g/lZjNzIXobBld9iQWmbUVrrhNrz20vSu
	ZytvxpbC/B3U+FZzB/MBFQ0VOj78EOP5WL+ptR7X+FOqg4Q9i0+huKJN4BLirYtaeJnszA2YuEr
	MD/ncKyF7PsYUcXeBRUIJe+Q78qyJnwTl36g2m1Y6iG0RiUF8jqjFEota5TubYvmWxLGF
X-Gm-Gg: AZFdTZeFaiKX3yWf28wWKmZNaARpUNlgHwkoYLOCLfN+YnPVGSXTl8/ur4nDnaPF1ja
	8rnCdajqrlo+x9UeT4kujybJ88puOvAVBBMmAV4/FEvAEMAwIG9xofyjt++1sKy3OGQaH7lEYmq
	8y0PSDlhIVSLZD8pI+UfuP7mwtXogX0f+ncXDW+0h8LqtlztnzpbOmCwEpHlIBFMyGhmN/mZcsY
	28VIc5+PtBOFeVgdWqx9zIVy5et1cFae6hIbXOWOWvT5caHr1q+zVO9pxJx0sjdYmWkLBW6CY6N
	YYD1KTYARkDcKBWWhd/FpRP3SVFPCwvFKQU/+1AmFqQa4PwVxCMSanJe+szxDaMZelAYQAkP1wG
	vhwdpAqv0Go8S9PpPklj5mtP3OhC3U1jp/l9pLSrRR8blzPgEBrxtz924tZ0sq5IaAvUtQrTxEY
	d3hHyO2x8YqH+5PhjoU6up1RC98Lm2IYVORltXY6NIwKBZCCMfNE2X+WHCILgPmMR2ASsxyeQQ
X-Received: by 2002:a05:622a:316:b0:55d:339e:1f94 with SMTP id d75a77b69052e-55e9909dddamr38030891cf.28.1796985608096;
        Fri, 11 Dec 2026 02:40:08 -0800 (PST)
X-Received: by 2002:a05:622a:316:b0:55d:339e:1f94 with SMTP id d75a77b69052e-55e9909dddamr38030651cf.28.1796985607594;
        Fri, 11 Dec 2026 02:40:07 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243caccsm4352551f8f.35.2026.12.11.02.40.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:40:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Qualcomm pin control fixes for v7.4-rc7
Date: Fri, 11 Dec 2026 11:40:02 +0100
Message-ID: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXzQTdHk8BUC0J
 Egne6eF8uYnaI2SZnWPnKrIlBDfJRKsfnjeM1xXMAKyylW+RP5IsL26JR9w6A7Do/LAro2alD0z
 5nvm2OlrcMK/yRtuiTaf95dOmmehxZuLNEp16ar/nNkZzH1/hT6b5iG/7adzY+qoxMxLkSIfE2K
 mZeZ2Fx2XANO931RAI3pokjvnmMctAfr2kZo+13MBHXt7JVkHoMcM8dJ260Fzb0X343jLpEjhPh
 zi6+jo1P6KVbREQQ8ebcTyvVeyCFxQQbIue8uA5eTLxFG7lCEzLvm8IMq6cK+LEfISWCA5fKQgI
 RDjegiA7FBpZ9Cqn2CnLwLz3A7Xwo7lKTqwGx0e8w0NG6smHP9n38gSzHc8Osy3cwbf3XkFxrkY
 uuYPWg5DYl6D6FpzmBq9Pew02Gj+XTTnLjS1HlHR8cS50RzxBDBakpzSZEr+27FfCirpTtzYGYz
 zrbqw1iXzBe+TDls3Jw==
X-Proofpoint-ORIG-GUID: NROLc41U8r3K4N7AtEsvLGKMBgvUj2zQ
X-Proofpoint-GUID: NROLc41U8r3K4N7AtEsvLGKMBgvUj2zQ
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd309 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=IDKVoB-BiV2SU4AZgUgA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX3sLDo9Uag7M7
 ts3G6LO/ggYSsRdFcu7n+PrTpyzjTjiW1bZJVJWMxz+dfJfBocgYwNyPQ5D7lGLkJWOrtHibPqz
 fBZMXnz7l3D+GfS2+mLaX9JUkLc0RcU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110042

Linus,

Please pull the following small set of fixes for Qualcomm pin control
drivers for the next RC.

Thanks,
Bartosz

The following changes since commit 83ce5ad7e1115b39f71fdd961da6b1b05bf2592b:

  dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count (2026-12-02 09:34:00 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qcom-fixes-for-v7.4-rc7

for you to fetch changes up to c871c47ef4a324764275fe36e05b5cc92e73588d:

  pinctrl: qcom: lpass-lpi: Don't touch reserved pins (2026-12-09 15:50:38 +0100)

----------------------------------------------------------------
Qualcomm pin control fixes for v7.4-rc7

- add the I2C strong pull-up bit to pinctrl-sm8750
- correct the pin function list in DT bindings for qcom,ipq6018
- don't touch reserved pins in pinctrl-lpass-lpi

----------------------------------------------------------------
Andrey Derkach (1):
      pinctrl: qcom: lpass-lpi: Don't touch reserved pins

Julius Bairaktaris (1):
      dt-bindings: pinctrl: qcom,ipq6018: correct the function list

Zhendong Liu (1):
      pinctrl: qcom: sm8750: add the I2C strong pull-up bit

 .../bindings/pinctrl/qcom,ipq6018-pinctrl.yaml     | 48 ++++++++----------
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c           | 58 ++++++++++++++++++++++
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |  1 +
 3 files changed, 81 insertions(+), 26 deletions(-)
