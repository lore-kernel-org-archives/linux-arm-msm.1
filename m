Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811383;
	b=BHyaAaFE20NhCaeHbKBO1FtGe+1fTyLwjg4cHjV6pi16tr8YTrVrqgaI7KYwg+X0F/qF
	 Oz+G0kqmo7C+YgxwPkgMMJ7339xgD2GmHJyqIcTUXngJJwv2llicFQq4ZamF5HRI9A4G2
	 1xbLDvVgSoxuoa19idUOHDkMnCpg2HP6WMiUb4/0vI3vWjnZgQuVilllpOygb3/sbss2G
	 PNL/kFsMJENszzSxoUQRk9/0Skjf4ipYXjF4DFHCjGeT/scLElqi1zdcLy1SCVsKxm4e0
	 3D6y1jV27XCNTtcq0d18oGp8h2sKdZk6G6JQ8mnqN+EkAUbThhDkTrw67jHPtnrfDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=;
	b=X53peEUg8Ng1dF1rE2m2ejkj+EkXLWFPNufkRlftSB8aICYIFhfZ9qT9ru93BCflknkM
	 QfgbjTe0IX5bW9T3bNkPdmYe3AMl4n90E3i3F0pxHjMcq7qVt1+l340hhV9Wm3w8AfjFP
	 LumE9sdCZB220wDqDHtCFKVpiT1vTZuvzirNONG5Gk4heReqaanpJHY4ZWZUqEnBCF9vm
	 IpOdMFo7Tcn8rGPDutL/jlOrHEfkbe+BHjY0Vb2rLrZsp/9DSMTPCgXh1c/VZzqesIFF+
	 ucEJ4EXpWiIgVtkfY66NI2kG4UcAh0DnY8V+Pls0q5Sw3g677FV7qVIAgK1m+PrgVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi+RkvXY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CampycQG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BF0606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BF0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi+RkvXY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CampycQG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aEPY1011747
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:16:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=; b=Gi+RkvXYPbRRGY4F
	iD8xekimtmBlKj9LVjjZjD9bRz5Ug4klasvT41zGdC1iItlQ23dmN4gE46+qSd0Q
	W2jqFiHbG0coV/4tmkJRb+AMOF3OLwh3EWgTaTJYfbwOzwGcMl+pRnBH4pQYk6ND
	OGmqWrvUhF3+GJFFHIOZ1NG54bDwuIouuxAjb2vPxIiRQ0D714yRclvnV+B+42r2
	z8P/46jsEDUzZ9bTUvTbdXsIwsv1nU15SY1xzJzIzT7D4G4eWAYJUQoonsMNj3NZ
	0JfFCQnsDkUXU/FbERxGxfySdCSAbHr+z1IyU4jbh2FmWlmPdWIo38rDr9otKpqf
	GjN/8Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresaw5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:16:21 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so2440516c88.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811381; x=1797416181; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=;
        b=CampycQGQcMvCR5wSx5fHs5vYjh3n7bkb2hQNJt9XrgL7EbzWuh3PWGlJaz8LciTPe
         0G58z8XyumN662Dmeb1NqEpR3HQ8pY06yC8nl1b7fWMD6yjCmRhMi1/CBZe6BxIBs05J
         HcTjdkc6TtaLn8VGsh76hJf0Rm0eT44pPnbxmGC2394y+d2tssK9dF771IYpErxH5PgZ
         jp0W38FiQljO2zMtUg2OxYvb1qh9GkyrPrDk7ZIictC5cnPJ+lgTM+r2thUN5CIkQoWc
         UJ9L9goYO55gJ2GVJAvBxyJdHXzQA+1LGC1FlXJWB3EfnrskEvio8JomrA52h51fp6Jn
         5wvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811381; x=1797416181;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HcvQ3ZcjoxN6oUUzI5xdIuhU/C4ThwMMKxSL9RjgWR8=;
        b=bVDILfWPUphL3faJK8AuYp84Yt7NV6kLIdZEi4LkjEFMvAjp+TSQ6TabSAvNH8j84S
         mEuBidd07gz5mdRBK5xkhFSdfgCfCz4OqJ1G6bfonn9dRBuDTQfJm4QjinwqAJOtNOGi
         7aUSNGB8Tpvy679mPFMJMc5g6hRt/M3pATaBnjcYN/pFDKbXF+rslGnK0JtgLMTOOkFK
         cPFUKSJW0xmhzv+DVkEIMKrzeyfTPAKVcxFQY7+Nc7EMUwJNKXNSHG3kbQlqArn6Clbm
         sIBkNEvGQTKU931aRu8EKIfxoP1AlTXJk1S3AbsdcH9WJtfds8AbxRmV2QD3erGxZ4XW
         CB/w==
X-Forwarded-Encrypted: i=1; AL+hErE4nxZUXWwOa5wgotRbeSyw/cDVXzBZS6lIVWDhxImKGToRSKrOHrL7gOf48ZCrMClfoB/bNBnoqb7Ax3I/@vger.kernel.org
X-Gm-Message-State: APuU4Z9WcCct1cOuFmmul7CSfn/0Uu3lWgJCkrY5RjLKvEWbizs9VrAd
	fdNs6AUtkHImQtGRNDu1NVv3y/iWVJ0+MGkKpz6tPawuw5drsonhmNhokz3Btte6tyZtILk+l8p
	zdqxK+aRwVxMScVJM9RAkcfCoh+iyL7Jj2z3MBcYTfvx1Z0V59jo+vwEEysr4/l3YNcBM2Y//wR
	Kj
X-Gm-Gg: AZFdTZeQqLDmPf1a/iwxSuSW6ONaTAEUaOwPORB9qhncIwxBGViJBPYpThwvbMBE5TA
	4M0NkZlGLlSddkHrElHtTXlKC5cti+APX6Z4lX24x6ymboi0jtIl0MGXpODC6QCmu+IqDYR2wO5
	Lu77S9PYHEXinHyo3ebwiPZ/C/Rui2mZQ7HwhoO0bynxaiPbqLLKXurbArAn1r55SPl3nWlbRTj
	Hz/20fSV6K/qkxKkMB9lyOobukrpaLIa0zLu4LKFqc0RA5Djx39bWvZpRN/cz6f0SGr6rkomdPW
	E8WjciwSUEcbSLtxXcR9V65CPOJGEAftqD0V77RgZmNWsCzZX2oj0A5RhCWUYSOi33WAwJk75Iw
	ZH7bpn2uMtq1XoYlmSZDM301h60/P0TMDRHHNY1cvshJdGStsxSI3a2+Fb/zPNZp5gUx+imNWe0
	OhwLj7SEb3cDnG3a/1SjEjqVwRv8Wmwt8ZBqZB7Pamdez9efhbD4g3+rI6i4BndwXz9vrccVsi0
	5fPUA==
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr1788054c88.23.1796811381179;
        Wed, 09 Dec 2026 02:16:21 -0800 (PST)
X-Received: by 2002:a05:701b:450b:20b0:1b2:6d5b:36bc with SMTP id a92af1059eb24-1b5fe8a35fcmr1788036c88.23.1796811380633;
        Wed, 09 Dec 2026 02:16:20 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6734896c88.15.2026.12.09.02.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:16:20 -0800 (PST)
Date: Wed, 9 Dec 2026 15:46:14 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>, andersson@kernel.org
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] i2c: qcom-geni: Allow minor deviation in clock rate for
 clock map selection
Message-ID: <axkqbkK6APXddyou@hu-varada-blr.qualcomm.com>
References: <20261126-i2c-rate-v1-1-6b8c5731077d@oss.qualcomm.com>
 <eeb651bf-a627-4442-b9de-da73f70c0e97@oss.qualcomm.com>
 <awkORIPhj/xiG2NA@hu-varada-blr.qualcomm.com>
 <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <dffada32-4630-488d-927b-e711f011c5ab@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX8f//QohmlPxn
 S4y6T1bPfQYhWLxZf5wsC3VsNwAMCnm3nG5hjE3IzVCRE/0gC6mxqRnHHUWb5XhU1zbC7RpvJUI
 A1w6AxCbWtYBAvauEljQ09OWXFW2XS0=
X-Proofpoint-ORIG-GUID: QR7nGhiFkcjE73_CWdXrSHirVsA4Czjj
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b192a75 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=BR6FUqtiZ8ocD0pw8DQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX7gKzxg3a3IHt
 qeg5FaomsmIslDqc3bf54osr/rT3g74gHOsTmwzK2xrkNHdkTP+J/I8DBxc/h3AmtpX3H7srsuV
 +f5+mAu3i/E6PZ2V2cFJBUpBt+xgw1CG2+O+XQC5QfkBvNfSpee2Jx2QJOaZRTVgxuJJviTupRD
 jXgwU/0Mr71P+Lyr4SSRVE92L2a3gTV+vidYm4ZJ4OBeAPULpp6zlIqYsi4RXXo3VCIbI0nKSPn
 rzkUZsrAIQqLu9odwew2rHXUq4Qak/QzGEeo6oRmaZHjrdhX1P1IVnubdm1TMSfGesdffUaC8o6
 wzftF4wPAK/T44bE2ImkE2L4v6rCMANLGFohS+PFkkZTm+lenOA6sqFaeUXAQZwGX9dNEDQJtc+
 XKRkHIPvqZJ7qK6kWJDbBG3dXUC9tbBzahl2wKraqlHwaS4ppozY9HF8N5jufTVIzbRwkJcONFk
 onSEez7t2ay5F+MkkMA==
X-Proofpoint-GUID: QR7nGhiFkcjE73_CWdXrSHirVsA4Czjj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On Wed, Dec 09, 2026 at 03:06:13PM +0530, Mukesh Savaliya wrote:
>
>
> On 11/27/2026 10:29 AM, Varadarajan Narayanan wrote:
> > On Fri, Nov 27, 2026 at 01:12:38AM +0530, Mukesh Savaliya wrote:
> > >
> > > On 11/26/2026 2:09 PM, Varadarajan Narayanan wrote:
> > > > gi2c->se.clk rate is set to a value of 32MHz +/- delta by calc_rate().
> > > > This results in the clock rate comparison against GENI_SE_CLK_32MHZ to
> > > > fail, and the requested frequency is assumed as 19.2MHz.
> > > >
> > > > To avoid this allow for a +/- delta in the rate comparison.
> > >
> > > By How much ?
> >
> > In my case it was '1' (i.e. 31999999 Hz).
> >
> It should still pick up nearest one right ? which is 32MHz.

The clock API doesn't pick the rate. It calculates based on the input rate
and dividers. In this case it is clk_rcg2_ops -> .recalc_rate ->
clk_rcg2_recalc_rate -> __clk_rcg2_recalc_rate -> calc_rate. This API gets
the divider values from the registers and does the calculation. Since these
are handled as integers we get these kind of +/- delta.

> This 1Hz can be an obvious measurement issue also OR deviation too.

As I understand, there is no measurement just calculation. The calc_rate()
function uses the mult_frac() kernel macro which says

	/* Calculate "x * n / d" without unnecessary overflow or loss of precision. */

> And more is possible.

LLM says:-

❯ What is the maximum error that can happen with the mult_frac macro in
include/linux/math.h

  Searched for 1 pattern

● The macro's rounding error is less than 1, and the result is the exact
truncated value. The one way it can be badly wrong is overflow.

  Rounding. mult_frac() is at include/linux/math.h:120. Write x = q·d + r,
with q = x/d and r = x%d. The macro returns q*n + (r*n)/d.

  - x·n/d = q·n + r·n/d exactly.
  - q·n is an integer, so the only truncation is the single division
    (r*n)/d.
  - The result therefore equals trunc(x*n/d), which is what you'd get from
    an infinitely wide multiply and one divide.
  - It also holds for negative operands. q·n and r·n/d always have the same
    sign, so the truncations never fight each other.

  So it never loses any precision beyond the final division, and the error
against the true rational value is (d-1)/d of one unit at most. For
integers that is strictly less than 1, and the result is never off by even
1 from floor or trunc of the true value. The plain x * n / d has the same
rounding. It just
  overflows far sooner.

  Overflow, which is the real limit. All arithmetic is done in typeof(x),
so the error is only bounded when the intermediates fit in that type.

  - q * n must fit. That holds whenever the true result x·n/d fits, since
    q·n ≤ x·n/d.
  - r * n must fit. Since r < d, this requires roughly (d-1) * n <
    TYPE_MAX. This is the usual way it breaks. For example, with a u32 x
and n and d around 2^20, r*n can reach about 2^40 and silently wraps. The
error is then unbounded.

  Two further catches:
  - The type comes from x alone. If x is u32 and n is a wider type, r * n_
    is promoted and q * n_ is computed in the wider type. But the result is
assigned back to a typeof(x) value, so it can truncate.
  - If x is int and n is unsigned, the usual conversions turn r unsigned,
    and a negative x gives garbage.

  For a 32-bit x, pass a 64-bit x (cast it, or use mul_u64_u32_div()) when
(d-1)*n can exceed 2^32.

> Should this be fixed by clock API ?

Bjorn, can you advice on how to proceed?

Thanks
Varada

