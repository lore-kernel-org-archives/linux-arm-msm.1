Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422224;
	b=F8Xhcya7nDEx279id5XBWb6CjFZK7JOw0/ErwtVQSoGafdwif50wy0xhRo/ICq6XScQQ
	 YBrUqzAENly1jNatjkMbRqcJyh3iLzojF98RgdOjOQRfYnD9+a5TXW3OjCque/QXMCSoU
	 6i/SRc6S4qbpgZqESAfu1v3Jj1e6urp961u9YHhddCxyFpIxwe+jeZ22F53QkPGlizdtP
	 b//4Hagi4IFpqZrA6ee9bjYCxKo1TYpS46OGsukVUkLIBrKVuoSA8rzTGJYhvvsPlZtbf
	 hAxuRG7P8638NJdZz8BmKP05KBpFMEZwyPJV3rLUS5Xj55c1FaaY9Waa5HO3tJRK/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
	b=XIjAmH7pL4KsrrUBkZd4PX9rqx3MxP+NsI9bkr0gjMAYM8TdD2qyEr6WyzNi8J/9uf3Z
	 YDDLu08s81asW3VqfaHKVa/tgxmwgVWrVT23NTmGVJxlrwU79dozdrmulFVjt2Z6OgpPw
	 fFstl1rxuONf9FiTEYq5XCkRKHIxc00adHHZ5MKmH/Zoo4jJMGBgH5aSuRbWtUzTeILfk
	 EpZNvP5D45dYyyVLc9cIMxMc934t2mzgRDlA+28x8vXabGXnIWWrCzj2mQgE+y3Fq/RzO
	 8zVdYM3Dbj35TpVzhC7wTC+nWcXoiaeRhI3uZBrfE+FqQz+Seez6knrqICUbsIJ6EWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E13C606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E13C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EybGNdTI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQT2yWH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7v32935563
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j1zD4icXl4ZScW561tMJ7fsF
	03LKBkTDUlaGEPrgHOk=; b=EybGNdTIcMaybZNbY+SP1ryb1PnNQ72IAuDKVIKO
	ckIuNyoGwtU2DMoNdVNh0YcpLCqaswdGgI+ejfDHdvW3KMfuzjlRVB518EuL6Ksx
	9trdUMh1K/33GsfVlTaLHPOlBgIFPJnrdZS7rOgfeAauajn39LvGtio9Os+eq312
	xCwikvOX+YIEuPIKEcVG5ZRg12gsCbqgQQ2PO4Ob45I8yEi1s7Pm7ua3gArdQP61
	osL61N8Lu6+6JnUh/o/rlj+1km0J8dis1vtji12imAKOsknes4QkEdT3aMnJsZiT
	drlsx0Os72pVd8rGlnEghh5uXwr9DTj2INxHtv+RdqYY9w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gqnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:57:02 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a4824d836so3685025eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422221; x=1798027021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=QQQT2yWHQDXQ3pRiqnPmn6HyGRmp4+w4C9OG+wLwHV6knFHFMTnzMSJUWSMrMO9bjt
         ljjXCSDkSTZw0YzKWj+D0AZ6RdwMLLsWxbDWYdaP9VpRkK3/rzNK2wrv5YTPPcYwszGc
         6to/+PikqPSJVfYArq4PHc1cd/69E5JfjAyzSBtwUvh8iR6wwF5NsRGCMBa1vt7xHCMM
         ZFBPGU4z4jTeD+Mr8TPJbNhs1GVp3FaQAly7iaN/0TV9vWRFoE6w/XjBduK27GkWFT3k
         xEbjjwUwzjefs4guCOx7Qsoj3jUM02eMOrMKYlK6vecKcVEcBygaVzEupTYqZ8IhCdRK
         eL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422221; x=1798027021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1zD4icXl4ZScW561tMJ7fsF03LKBkTDUlaGEPrgHOk=;
        b=nGg3vjYh7S0uWrKyRspd2SjnZTBkCra/oYGglB42T5+QqzDcdqS6hsORTrE3WNiIjl
         ZGyvbZsTZGDOZzCaO2EC+S3+ZptZC12W0yqaDqo5z8MQVBYbJEY0MD976kOtR1BONmEt
         nUGEbzBM1lSCQvthHtxj/quUnd7CLlzUCYtJ11eDtZ2Y+CEL5YdJ0rmzqVHwEA9bRbkC
         s+YaNZIVmi+k01PzYryIGv/MhaX6G+b4sy4PPK/HgMKGf7KDANgxw+rLpX54YYvaaHg7
         VTjKBDuzXxtmS5IuH0rbkkpaDQVTmQTuegVWtUndauhVVnouWieAGZlqCgdGzgSa1Y3P
         6anA==
X-Forwarded-Encrypted: i=1; AL+hErH7EKv7o0QVBKrvvzjhb/Zon0KftKHG+ZVkd2n0xYCPtHtthh+uVyvVCgEWaSg2hdnjNjEGIvY7NU4cjy/P@vger.kernel.org
X-Gm-Message-State: AB4q+uEwlUe34kq2a3IGKccrygYxqho50qmOUXDmFr5sIpbpFk5A2DgS
	HmgV1pg40Xsiw+wsidBWF5rucVTLYhyu4GOOvZlxl53NLc64Cgehe0Sqf3Wb6l5C+Tr89NFelOH
	CH31EmiBKJy1YMNBIHF/GU2HJgP9YRVvHgBfo2oFATQX/8ZThHPEpq+kM37kt5rRgIolA
X-Gm-Gg: AZFdTZd42AZiPo/qf5E+7XarN4xWzVhjBlKBEn3sFzjz3/C82uewL/NJWQI/okZSgxE
	UEjvsL+8bJUNimAilWqyDSV+toA5F74H8glB2DVAqHZTrgltLNe8Vg8SYBficB5L5WdQ9veQvux
	p6BK3gvfHqc67KPJ0KC0r+Onlc+M8s+Jl9YXazOoBGOBTFKGPVqfDNRUvKHYp8x4YF6Qu78taoP
	JvMPjNjIN9/38hMRgSINkdsbRmPk1r3NLvy7TQOr/d0ER6F/yDa8/p/GsW46+K5dTefVhnZbQC6
	50/wirYQiTeLKI8btxvvoGYYa48hCz2FPiHfeJ80n4nD2K+4p4V4qG5zy/nWXqQRLFbJsFrWk30
	e8D5Gt08btpvuHtEh6TjlNr9Ygeex0aqaVTez1JuvStiR4IuN+uwdtmDwUTtVhqWDpiy3FUOebo
	RtbXL/9dqnSlxNg6RHp/HE3Xyc3A==
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575906eec.32.1797422221161;
        Wed, 16 Dec 2026 03:57:01 -0800 (PST)
X-Received: by 2002:a05:7300:3b24:b0:389:e910:b742 with SMTP id 5a478bee46e88-38a57807183mr2575869eec.32.1797422220471;
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm1109163eec.2.2026.12.16.03.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:57:00 -0800 (PST)
Date: Wed, 16 Dec 2026 19:56:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <ayJ8hhKCP9bh-hI5@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
 <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b227c8e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=yg_oRzpb5iRVfaXmZjEA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: fo_TgkFvCoOv7qCOmtQyNhiaRDZTFiRZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9u93QIiTbpqu
 DXy8it+ly5lxIYfsSwwgfe1NjMfAic5S9pnV4hKaBsQm81xDsd+yaWCuuNUDohVmN3510yG2tBn
 RL4L43zaj50kAYXHK1lfTRcJPuhS0B4=
X-Proofpoint-ORIG-GUID: fo_TgkFvCoOv7qCOmtQyNhiaRDZTFiRZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXzZ3lVPFMRZCe
 vpjyBBjUMBDpKTXYeDT4qfMqCRSrtYetXJYofSWBrRhfdrttvyECSU8s9P5//vBIkmY3FWaEftV
 NNV1HKKPBAy3K6YnmD15fksY4tQUbZkg4QS0CE3ocCvecQ8jQ/yHirjoi2pg1QuQwBymSypxDt7
 BVlIrgnCgNPCEb5VWEibeqKWBfX6N5QYzqukb+vPUDvncrxdAFKjjfuAbplFfGGUMDNfIBCheja
 fWis1dSSxAihLt+6BaJ9NzMiEQ9diyBbosLF/hWdD/AltIFW/t4Y8z2rnuSo99XTW3W2CzLgFDD
 nZ7J9JdhjkSb+pttp/H2sLLvN2c48NDDjjLmQmMtY9ngvEkATqOvFmjOuaFho11pPhycYu+cUGi
 ZRt6ATGmRe3tC0p/XYxR332dkgh+HKyInKQHqZd+raU0CZeVeutnNn2txh3QhfT3OtqiEZhmq3o
 c1diNRGmqowFics5vKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160047

On Tue, Dec 15, 2026 at 01:01:12PM +0100, Konrad Dybcio wrote:
> On 12/14/26 2:17 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens when the ADSP restarts while the audio
> > blocks are idle. The driver never programs the pins again, so after an
> > ADSP restart every pin is left in its reset state: an input with a pull
> > down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> > the clock and data pins of both speaker SoundWire buses and drives the
> > SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> > attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers. On runtime resume, compare the configuration
> > registers of the programmed pins with the copy and, if they no longer
> > match, write all saved values back. Write the value registers before
> > the configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch.
> > 
> > The consumers of the pin controller resume it through their device
> > links before they resume themselves, so the pins are restored before
> > the SoundWire controllers restart their links. Pins are not restored if
> > the LPASS is power collapsed while the pin controller is runtime active.
> > 
> > Initialize the lock before enabling runtime PM, since the resume
> > callback now takes it.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface while audio was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> > +{
> > +	unsigned int pin;
> > +	u32 val;
> > +
> > +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> > +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> > +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> > +			return true;
> > +	}
> 
> Hmm, this is a bit of a nuclear option.. But I suppose it should only
> take a couple dozen ns..

It's one read per programmed pin, 10 on the Slim 7x, and it stops at
the first mismatch, so shouldn't be a huge problem.

Shawn
