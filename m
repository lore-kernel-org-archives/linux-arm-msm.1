Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688018;
	b=MqwQyFDSabVK3CSc89yZ5pzF4cMooeVmjjkrr3gwC8VCw7A0qY2egw59ge0c1JnHdyxa
	 DdLKPW/WGRtjpExlaAoUdn5tfCGMwlzr7+KCJFjcRJfkuhLg5/xnaSw/Mq8egT04sSDa6
	 sOeZgxYWZ6M7WK2+ZuiAJi5KlaQj7rkkinGEmRpyBGd+IDh/bJkr89K1sGe0ilSfE7N+Z
	 1Glr0ij6TQ2WQZvaZR4rw6clMrxqsHx23wQ+pwAjYngAfxS+UNh8wlnLDnbUG6/qeYEGd
	 5JXcC9XunuyhfRJtlqfV9MV+Mypato2jvJq0gtCIL2mDf8wnmebqnEfXTXk6hGKCk/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
	b=01Bv/gdG/jQYY8kUQgmn39FkR+yJ4PoQEunD55CnVR4Qp3QE4ctFTE+gnrdiCm1zxkIC
	 OwZ15A5Kc5+HQBuis7lqmo2hKqqw1+HbQuxUeoQ5PZSUoUpQWpvKCpg3SUzsF5UuJzhq7
	 zxw6rZPx+dxEnRXA6w+7JMUX+cLSNHB023HVnw7pe/N9/QEQMXOnU1BlKqDvGuOILIIyq
	 o4ckSbrlOP7AjndArx4FRM3WZbOxDgIdpKsGTPycQ6Wk40ORM9yxIDWt4iLOkeFD7Gp55
	 aBg9ICFaj+QzHLqXVr1DKZV52SCWXNv5Ut7hXSseE0ASz7Ry0+YT6XQCamkvwa0lMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44511606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44511606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26fSf4012967
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DHA6bCHPwqVE0N4zarZs2p7H
	2eNg/7siuFihHzVo8Fk=; b=BXxRc9NaL7N6i0GfUBOumAP2c5P6boszGEl9llTG
	2tOqBKrN2ReBHyvhJlYdtYWH3J0wfNWmTyQkm+ttGaZejbrlfN73jtKWqmwujnHM
	4pCne/pbyTOpos8WpKBXTZYpSMcdxWEP5n+VQ0JX6TeDTnmahYO5RzJSqJLOs9sv
	8XE2IzEKQWln24MYoSadyV3fZC9VDHL0VXclqEIa2le9ic9LYTpnPs/1c9tq3asY
	+VBt/fc5q38dHiQD5ysR51InEu092LSAuhotBeeEizTc/P4RIJHPrqYhIC8Uw0SI
	Tftp922iXdq8QL/64a0N9fYQa6ykqxgRDqndTQ9FjW4+Wg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa43kh3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:33:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2304e2653so6840135b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688016; x=1799292816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=Iem+cn215/LrCGbBen0rWsknOp4VveYlO6QIWNA0eXkL2ti+u5g60Otft1/h6GbBot
         KrPQDCs2RItZJPVcA1rWSSV7FZLHYABUZOzA6Pz3LOq3rxgNPAxv1nVKgfHTtD3BxaRr
         StLnL/gGovkAkY5uPD8eG2W2MruK5HOiJoM52Ecq3aWI4GGifFz1U9xQkaULFAPCtKrC
         gefiuGHUOIidGtN1gLtu6y6367WClInww9lmYK6Sz+gH5WywE8kJAcTd+rQ3fHLL3/pS
         eumNJ3Mv6sJZ+mtkKnM3nMVJBHPLelnzdjA1Qc4/Hfcfq3e+RQXSY0CJoH+keENQkupf
         ux1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688016; x=1799292816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=dDe1NeDwNQcIeIvcZYeQNGSBihLEIl7eyHaF1Wk3fVHabSU4fYSTh5fgGVHeb5lQAb
         GNP5KoEBVtMt9YD/eYbSFFJt+ijyy7nv0wVJXoN/bdePaxzfZVGKdi5Vb7+3rmBr7Zzr
         j1Qzb9Hq1nb4evWxtypNiis0o2J17qLJzsVc8adnVbQKdIGCHlMDdjKXCcr/AUgeJ1Qw
         vbBB7yLW+x++FGh4dLyzpn8puxjaTuMTbroeub2TUJoyJeaChjPB/qoB7sHlysczDFYM
         SU0Xr4Y39cJDOOWR4mjvBnJBpVn5Ut+sZK5GnuS9F1UvLCzG3SS9+t4Uk3q/gG3Pz0eT
         1UrQ==
X-Forwarded-Encrypted: i=1; AL+hErFqWaPYjAU7rFljmGthdo3/Y8vNXqD6Go5Y3g5Sq4GZNlmV7FDeFFOlAvFWTYZTWxf8EGkckUS+oww1PTEP@vger.kernel.org
X-Gm-Message-State: AB4q+uH2WQvXcyA2nBmiN0aEM+Q24dY8rS/1zm7d66JVRBs7qNN4gF3+
	jH3O5eNw0soa0x7OsC9GW7g0rPZoy1ewMB9mfJafQCFNUMaYXAIE/Q56Nq+a9lxL2Cqj7peHv5j
	8KzGn6chSKwwOWlgjhRG6baIw9yNguew5NtnmZbT1yLIN8cuayfRlsbAIQQGi76M7Ra9x
X-Gm-Gg: AZFdTZcpauflOd9CIGdgSk3sk/JNEegyRrgHkFbl2RUM8O/ablzcBHQYqGgRG5WGSNV
	i3flLKfnZzhWssp3c/8URwZlK9nIpPeD0wSav0j+Q7EAoQ+OwyK9op1t7mtX3HASkC0dC9Zc/OP
	FzEMIwNAVxxSQ5juXjMnKZeEWTnC3m/38SeE/pgt+dA4Ez8HLp6F7uVSIjuIS4W+m5lwse2Nb7l
	FYi2ukAq0kAA/Y5MfWu6aDcEG66qp1DK2n1Zy7uSD7QbyLYa1EMS2Hjn7DlJ/G2yIu1Lz7vAvea
	9AhVb2R4uBcpM8h50e3tSjmKGd/zauYwzK08sUjp2CIEw+LmZRd/1i0kVutWB41bgdXg7eaW2oe
	+F3iE3BL5wsdvA5ovKL9cK1Tkk+saNIJ0wqslOcvFXj9GRxJBQ2duPDH0hCOsKnr6hvu99hoClv
	nTwmym5Qd1yM0XorR4n//s
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614836b3a.39.1798688015943;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614817b3a.39.1798688015428;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26084787b3a.22.2026.12.30.19.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Date: Thu, 31 Dec 2026 11:33:29 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azXNCdRRJDqwTEAu@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfX4Uf4OCoxLfMO
 lWepLfa13E237TUGopCkIN5xEvJaNYrGOPk2Lp4zVnTdvYXjOFAlttHh5wjMcU6f5ju6bzcWzfY
 28QEsNGF+br86bcJ1TGBp5F0DSZhiMkbZEHAnDbd43SCb2hL+AELe/QVkiys6O5S6Rm/mG8+dk3
 nW3inynLhHGFYVV0Bp1rXctJnY411nubNjNr+fDqoIshUKsd6y6wyFmaWz3MUjrW3nVPPokPIGU
 IS/KalIK+mkbmtif9dCvDEYUtV3xPfq58+ZcJajITRHD1LqfLv++SV5aBxjqfCEpudUrJA+4keH
 02QHr7JDdNg6ek4OAJnWiwacFib+BjUc78Bf2KRK+Cfk1JT9zvCaLzPPvkGxNakc1AeQ5puASHk
 vhdnjY9VzRMSu+U7lKwP8MWqAK1AStOppj6bMrJ/jRgbRXPFDqJL508Vy5Zxj6ENezARFwEM3L0
 H3qf2UIDmDSFdflGP2w==
X-Proofpoint-ORIG-GUID: 37tVGEcaFoeSgg6Ow9VU2AlqecB-Qt_n
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b35cd10 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PSaftAtngRhjnNTBEN0A:9 a=CjuIK1q_8ugA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfXyBnmq2snAFgl
 TCB28paMjh+50dSf6+RFfASJ1w+gZ4ky76Ud1EWFeYCGhlZx4/0Qg5qDC4MV7khKYmpnHVWkisb
 wcrbGAyTD2cwYxlcjKihFiPPhfxkJX0=
X-Proofpoint-GUID: 37tVGEcaFoeSgg6Ow9VU2AlqecB-Qt_n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310013

On Thu, Dec 17, 2026 at 11:45:27AM +0800, Shawn Guo wrote:
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
> 
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
> 
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. System sleep still forces the pin controller to
> suspend.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I will send v2 to address Sashiko's comments.

Shawn
