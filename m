Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558178;
	b=bnCQusvXasYqmQ5+6vSNDV9CjVh59KBNfMiKuWgM8J2hd/OKn1ago4IuZl7GevRPG4u7
	 fZmFU/0ItY7BqlnU3FZabtVkT2Td0prgMtLnvWdBSa+Qeb5B0qDtLcK1peEkNhDFehtng
	 YdP+kP8Y3sR8CMeTwmpKUcr4SADFlhYp/Rpmg6BE3HyTroJgcnkL7yPjDjH3iWFFSlMMh
	 GNrvY9bQGNIlbpCVWlvwrG467yN/34g3+FIEoQzZwiRR3j3VxjbpN546wILrTZNOdRXoG
	 USM5MnkCpINqx3qDqSdNB8b0VEWcowGBiT/pTkO7WjeYnpTZT7WhkuwWvcdFdfp1owA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
	b=qTvanCBiyISL3fC+RmP7n00KShzVi+tflBhCCTrl33ctK/o1DNt3LbFQ9MFi1KhMYTbE
	 w69LeJr9/CmMfaHuMQwjVTYlVNIPNqz303MajtFzPftQVT8ffloWikeNjN26q52w31Wgs
	 c/D1G9XcJADIlECWxxD+PrIzHo0Ae6qylJJwqo3EmoN7m7xF9cb3Nct27Ks20WvTexi0k
	 mv4kAv3kpTa7mOBPXLxpoqpY7aC9NOxrVmiaCLq8gMjAHUi7mCkE9GJs4mq/+rk+/HAju
	 n/V0CjGOZUAhgjOOww5NsTXRl5CpElAqm4WAKQymLHzSnW9B5XBA1a/33HJcJgFSJqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lym5beNV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F42606A685
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F42606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i5kAFxWw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lym5beNV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkt48834944
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=; b=i5kAFxWwWakL5r2T
	FLRj92ggShA4YdvsFA+BhIjnTkDJTkmTMlv7EIGO5R0K0pMTj2ObDUg6horztBLM
	1sDfVfavEQ3rvx+uLp1DQeJVtqSvdSc33hY3wV8Fr9oAWgglU679lcEDYRlsUI+i
	PHPu8Kf9tVRVxbwb//dv/dY6Dx94pF+fiM/Ffa39LJF78A4QGVnHfjlrXYljZ1T/
	CnJIHIQAc2UDk/KgXliuwZFET2fFVCPKye4+BEUS6GKYQGi10/xJn2jKWSm2x6zz
	yhi5N+hmQ7nBZt1F4LppT6MU71Sk/gCG+/flMok8RU3x4KZWD1XlByLmID9+sJHn
	fSzQnQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs3hrt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:29:36 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce138f05715so6061083a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558175; cv=none;
        d=google.com; s=arc-20260327;
        b=SS4hlaQfTUvIfAhyjeTZVdkj5GVXuIhul4RruDKTxG4dGyZugHln4ZUFJUCgu/wR9Q
         VFZ8P3H77IfL6ta5ytkh/A4jdwv9J3VyQe4dfWWEhBQtBMDDZmYLbYFZQl0fiIbrcVRZ
         PoAgjnL5FZbwWB97Pp2b6OXZwolt9R4tsQX3cK75Fo8atof27blXjTM+Gsou6hl66Rx7
         uzzMRx31ERQ/QTHdM57GPso/t6zn5To+2L9gjG+aLNNJxltv/NL+g4O1Yrdb1V6I8Cbt
         GqmqAd3Sfc0/zPzCnK9rhvTIFPnAC+ErMVMBKLp8qpZS9S8eUoR2nRc6MB0wKKZ869Zm
         iYaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        fh=gTbIfkhrLeknyjd6Jrdy89wLMcdXfXAdbVWF9tPr6SU=;
        b=LgTPfjcBpFhprye+GdLdQScCGdjuAh6EA2MkYcG7/t6p3e2JMpdIWUs4d7t7rIjFyQ
         RTG6kCCL9UMeg54kV+JSegwDdk0TVzdbeHWAV7botJC3ddYy4Ia5xpGWR99i2P7WUD7I
         bIVV3YhZvbnVkehmJlJOwDjwD/w5oodiUx/TM9Y1DofXYfxqwf/Hu8OQ1x5k5cLFJCKm
         6l93mbGqY2zLhOfT6PRUPI0NSLXoRMH2+JQsWt80V9crkY4kAvM8nIN0VNC25cR/WhPT
         9FIWyEwnSZTF0QC1n69l490kHT764rYFwDTf1Foz82eptVFuGHoZr6KquIyHb5lN+0SA
         zHww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558175; x=1799162975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=Lym5beNVWcfxyoiILqfSvL48mF57VNmeytMXK4azqiosTd3QcR3niGX32t2XWNnxJD
         KvrvHruDZTL9pjhevw9VBGUUbVHZH0HfZsxWk4GWoOpzwSq2QHmYfKaxNa0AW+doGc0h
         y7C27XRlf1yjk6ioaDGkXnhkj6aruyHfAif+i4ScIwXvc1FnqVLvzfj/LXeyc9ZAqW14
         KpcAFgzyFnGD2aKY9/zQ8RxuLg8XWr+ZpL1SrWmtePbkFv0zy+hNViz3eiVe+HhRPaG0
         TFib9cmxc5lfAQ0kVFqczly0cmCbaF6ietWuBw/X8nV+0n5qpxSAayHKrGXW9C1m9BQY
         3ung==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558175; x=1799162975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=czliNS1uJ4Oi02vvbf1P7pmRa9M1Af07W1nPrwYoqMM=;
        b=xDgjyic3BVfUBeDuZBiB0H2HA3SM3tEX6yzF1LdVjDuLsDKRWSNML2sX2cMJqAssuH
         0YOd0jaOrzSp1R/jio+VideOWlcauQSeakquZXqkAb1vrLYlroRRKjHpyDHzGIEgiY3m
         v3SAeC1BBE8ZQd7WG64e9i4Y99qe1G9NF1suLtGwkt3zXdOR5J2+D9nmikBsyn0xiE6o
         MZsgF3RhbvjHR6RgHcvBFpr9q4rj0SC+xteQFTqizS9QEO1+OQWX8Vcyc1kq08O0cXOm
         91i6SaWXSFrQG5RdKwlpOQ0JLCZmGARFNqqOQzzOkhrjRrYGQR213ZcjdT9/lFAQGOtX
         bIqQ==
X-Forwarded-Encrypted: i=1; AL+hErGLLRIyK0i7CUmvpcOQgEDBNBGywX5KWYoV3q2W6aQobJZmPXsvSSwsuV/9c2aUAsmzm4uPQUVf7f5EPQBN@vger.kernel.org
X-Gm-Message-State: AB4q+uFE59FnoeOhkxApVMu3HXHgOkfExoePoik8ft8NG2Xbqm/cka8F
	jTpG/2oHXTqXxY1+t0b7TeZ6X4U5crvEUScAsacc3jQADVxAS/K6hSHdmeOwFZNiXXQyTZH3cOo
	TJG9o9l+1hiXhwFHFyZknvn0m3Q7oselSukOy3xqZcNYoLAg7OhOCF1hJR+gU7jbDK/ydUb+xmG
	JuYT0uTaqMjPLHU3N86yN2K7d2eImGeC+hj9KYo/A/AYw=
X-Gm-Gg: AZFdTZf+XGiXKM9psMeaH3VqJBxvrxl0RT2v7VrxgvIg+4i4NoxR9oQGFAT7BwNUqK3
	fj66SraxaYSWozdXEj7chS8beldCCWHRzPnlp63vueYIw4IsrC0VndMfjMXTaR/q/O/NLkPbb6Y
	QPF0qOZ37DSbGjRNw7zNr5cx8L+lROahbkphO23GGOwyEnAvSoZd66+WnLhuwRRoXo5W/X
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-430df6cf309mr19722706637.30.1798558175173;
        Tue, 29 Dec 2026 07:29:35 -0800 (PST)
X-Received: by 2002:a05:6a21:328e:b0:424:f464:c4c3 with SMTP id
 adf61e73a8af0-430df6cf309mr19722670637.30.1798558174678; Tue, 29 Dec 2026
 07:29:34 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-4-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:29:23 +0100
X-Gm-Features: Aa3M54rDe0m87dVc94wfgWbEWjC7qqonyp9euip9gXRghSXD63xzU3n-oC6AU7A
Message-ID: <CAPx+jO_F2QmryCDdxO=yvgjgt8TdODFD+ABJBnmDT-57i0r=+Q@mail.gmail.com>
Subject: Re: [PATCH v4 4/9] driver: core: add dev_shared_sync_state()
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX86UnNBMuV8JF
 /we5sVYzjZwigwahHX5f3wQtPvTQS+h7FW9AH1sv1e+v8Gkh7DZ0nH8hFYeyO1QUcONA9TlWKl/
 AjE7dx8BOHYq/XY2luod6Id1R8vkbFc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MSBTYWx0ZWRfX8oQ8bZrNmJTS
 YW+nyLL4wqNKUTV2BSvJLsgJCO3lM4Gkr+SVqC2VL3SLlQHN1iEmajB6aIwjIPnhHvrAzWC0aEd
 YZIAlMI0VX+Iia/8a1UvO0HLreDY5LrkcBQwhzu29aRyyf1Txim/1s7wH7A8sOaNe7iJofc9aPg
 Ng4bGkpl6SdbB4GtLV3+1J1trtg60dAOP8z2HRPOnl5LuLRfbdYOYYyytzHfxXRX9cnyYoBirzO
 irARh70Fp0zCG3gAGmxzeziO3WhRyNjZws8SndDdhIxNg0nc79mSbEVn1mWXFAcV6zHHjdGHfj3
 pVFkcXmwQ2WGR5qNv5nVd4Muu+o94tembxDGKsuCKODgZxiUnjV0BkAOCC5VgYDRxDTKTQ8JZmD
 Ged/k+9N5SOngSPGxlM/SO00nfgss9pJ7X8s6i0gvdnWWuyV3L8KpOY1h1Q6yJX1nXmAEwfDwCY
 T5kmNE8ghiU84437pHw==
X-Proofpoint-GUID: 4zQ8wfLVKkjtEtChmytvnawn0bfN9g2s
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33d1e0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=OGjWj8McAAAA:8 a=20KFwNOVAAAA:8
 a=4TLvZH70k8p4G6NDsnAA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-ORIG-GUID: 4zQ8wfLVKkjtEtChmytvnawn0bfN9g2s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290061

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core
> only allows a single sync_state callback per device. At the 2026 Linux
> Plumbers Conference in Prague, the discussion settled on rather than
> having each framework install its own (mutually exclusive) callback,
> the clk, icc and genpd subsystems all install this one shared callback.
> Because they install the same function pointer, there is no collision,
> and every relevant framework gets a chance to run its sync_state
> handling once all consumers of dev have probed.
>
> Link: https://lpc.events/event/20/contributions/2504/
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/base/core.c    | 30 ++++++++++++++++++++++++++++++
>  include/linux/device.h |  2 ++
>  2 files changed, 32 insertions(+)
>
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index cbe05197d4a0..3d35becbc076 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -11,12 +11,14 @@
>  #include <linux/acpi.h>
>  #include <linux/blkdev.h>
>  #include <linux/cleanup.h>
> +#include <linux/clk.h>
>  #include <linux/cpufreq.h>
>  #include <linux/device.h>
>  #include <linux/dma-map-ops.h> /* for dma_default_coherent */
>  #include <linux/err.h>
>  #include <linux/fwnode.h>
>  #include <linux/init.h>
> +#include <linux/interconnect-provider.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kstrtox.h>
>  #include <linux/module.h>
> @@ -25,6 +27,7 @@
>  #include <linux/notifier.h>
>  #include <linux/of.h>
>  #include <linux/of_device.h>
> +#include <linux/pm_domain.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/sched/mm.h>
>  #include <linux/sched/signal.h>
> @@ -3251,6 +3254,33 @@ void device_initialize(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(device_initialize);
>
> +/**
> + * dev_shared_sync_state - shared sync_state callback for multi-resource=
 devices
> + * @dev: device whose consumers have all probed
> + *
> + * A single device node can be a provider for several kinds of resources=
 at
> + * once (clocks, interconnects, power domains, ...), but the driver core=
 only
> + * allows a single sync_state callback per device.  Rather than have eac=
h
> + * framework install its own (mutually exclusive) callback, the clk, icc=
 and
> + * genpd subsystems all install this one shared callback via
> + * dev_set_drv_sync_state().  Because they install the same function poi=
nter,
> + * there is no collision, and every relevant framework gets a chance to =
run its
> + * sync_state handling once all consumers of @dev have probed.
> + */
> +void dev_shared_sync_state(struct device *dev)
> +{
> +#if IS_ENABLED(CONFIG_COMMON_CLK)
> +       clk_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_INTERCONNECT)
> +       icc_sync_state(dev);
> +#endif
> +#if IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)

This should not be needed. We have stubs and
CONFIG_PM_GENERIC_DOMAINS* are not tristate.

> +       genpd_sync_state(dev);
> +#endif
> +}
> +EXPORT_SYMBOL_GPL(dev_shared_sync_state);
> +
>  struct kobject *virtual_device_parent(void)
>  {
>         static struct kobject *virtual_dir =3D NULL;
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf..6303c99763ba 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -1145,6 +1145,8 @@ static inline int dev_set_drv_sync_state(struct dev=
ice *dev,
>         return 0;
>  }
>
> +void dev_shared_sync_state(struct device *dev);
> +
>  static inline void dev_set_removable(struct device *dev,
>                                      enum device_removable removable)
>  {
>
> --
> 2.56.1
>

Kind regards
Uffe
