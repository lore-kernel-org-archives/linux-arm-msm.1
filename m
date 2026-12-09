Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791454;
	b=tGsoteMkcW6qE7fbUYEXLYKF83o3M+2MtCJ9u9yBmAKt1kviRtq6FC3o+F4TXob+XpLW
	 qPklpbA0CcFU+QCyE9E0/iJSieJMhSHPIW1R+Jl7QeDFfowv3PYcd38PgT3p1aq9AqqQz
	 PTFVlCCCgk30CkWSxBmIzUzoATObOIuyCyrrWQWsn588LYvXLnHHWDGRLql907lpRYvEa
	 vophYkNtAj9cn4xjwcG1e/W7FKqEeAFwieiQ0Qdh/U0TuUudhHfnk5hqAM16rm/4QBWwn
	 JDvS+pbRNp5Qpz6xELp5tjmiXQx0LP++2CLI/+AQOzOipiULFep6rRqWUuVfWw+wkxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791454;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
	b=jx1Hx2Ob8MYwuC6umglw71KFNU0Qw4mx73CT/maFNAOAgne4sk3FqmuqOwOv7BhAPI1y
	 RRvlKPHIYFx+avQbtl8h97bQrwNwWUh7hyJwju1l8H1mGtowGiEqd07e0SqkjZFnISmpp
	 raU0SFCamUOH7vfiWsHvHMod+wlJBX6RnUsc1lszZWueEaEHi7Q4NeGf5psteEMlfZsvT
	 ftExOSsaHH1z04PowFetet62Vwo75Rfj5g5UWeQja5AgJkqi+6j9M0ey3U/wwE5C8VIFH
	 k+h5MQs2Z7wO4DsrAXd3DJ8Ta/Bvp9Gi4M7AaOIvZjsE02CPJjpvmQiKT8d+We3WiPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbRc+vcY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fv8434xu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8BD606A320
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 04:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8BD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BbRc+vcY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fv8434xu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B948VaO3771336
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 04:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=; b=BbRc+vcY2xHoG1Cp
	kL3Bmg4lbyvfDKG9btUMBvVpvPrsqj6TwnR/Cqrwq7xNG82DtFnpxAXDq0GAjozU
	uDFBurAZAWrcM5oPTSZQb1I0lw2jLYY1q+25ZKJO/ueFMe5rVJ6k2qCqHaggijwJ
	xokBXlZGZlYWemwE34jQ1PQhCRqcckmVFV/e1Dj3xkNo+kb2+dj12rfVTkO0AUHS
	qvwuCZiNACioBrgwbsYn4UlVCZVx/VwpbD9Up7dXt5KBQQOOQUb/SgYOfUICLEiK
	3eLFkLR2qIHMvRu45TIdrhGJa/7i6keF9r/XN2ED4XCiPAToiaXffJpS8q5rutn2
	Wo71tA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres9nw3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:44:12 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so120916241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 20:44:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791452; cv=none;
        d=google.com; s=arc-20260327;
        b=BKPkLQAVdyop9ZfPjpPySmcINxhxbcj72KCT/S39WQG2VKaSECR4dWc349ImKJJcSr
         ewIiRMo1Q5maxRIGkEnjDnbsU2/myoicoFq86WRus3w7KDQBtz37Cse+pHVpppvCZveD
         70VPAvL9pp59x3pPe+6oAm5PzW/4DBuP4wWEIga+5/w4XbpKUoraIQ4I67TTGbeJ/Izs
         JnZC+vqAmonV5OtNQ/KQjwCUA9ZJg71bqT3NP0QvKmn1XNlpUtWTjdlknb7jFTp2xapB
         rzew+cLeKxm5ApoyR81ieMjbnxx9RiwehAZ5jS9MJiV5CvVprwoM67D5ogrXNzKB4Syt
         C5pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
        fh=d93BT8//05A/v9lxn5puejkLnkRw7lpKcc1Uc9jVzFQ=;
        b=lXNI0C2k6HqQqR4kNuRBS4DXBiSX0tjjcfbzBjVmjlWClcroyBmEmFa1UYc8CwY6QM
         Wi1GJ59VRSLbCJah7/JNp/HGnrV3HUzgaqV23Zj0I1Le/TQjdM9TglFljhX+H2eMHykk
         oYdu1vQAdsx++vNYn37CSjtDCasx/703ZH+UuxbYW+p9LJJMHrwrs+Cfi8AN/LLFvxKH
         ghV07mV6b1Ipngqb7QNN8y6df0eAX7CJWFhjUiG3amSJZm7Musuajd2N5Mt7x3xY36Pq
         uEfx4zlwQOS990riXJp9USOA+t2BXyNn5rcueOT5J+dNNDJC0WopCNb4l/FUZ+DJFwfN
         7dnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791452; x=1797396252; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
        b=fv8434xu86K+saGus8GVvNajZdHkM8RpC+r94/9GVgiqfIq8+KEscwGZsuTijDaDao
         vjc+VDaCxZNQiLY/QRfNuDmh5RuH9N8Vn/cFoVsDOBdasMFgc12TC+A5XlKcLgr8SZPv
         qgWfP54M2aeERyU9FjzMJ3XX8xj3JBD28CTfWpHlhhTshJldyQYGT9jVPzKfc9oCQfPB
         UqaWSM5Yf8CZPpOh5HGWRNhUcW07/UPGCZtwrZG2EM9zWUunUN1+yq9nMFCA+/xnhq9N
         ZtVgml+Mx3aSlffLAS7wBCvyjLfVpY4tTrfLte33IG2z/wc26D/wjQt6zkORU1rGIoy3
         k1Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791452; x=1797396252;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvKHHzV7vTNHDbyatCj1cpAb5pcbzo0P6CGVWThp1jk=;
        b=IsdBWI1sYaI2v9RZpM8E+cUFEOFopfL9IPru7LtaTiAzes9EhGuIpDmCOf8sZdQKbu
         zmVyFm4MTiqgEVH4Itoepl4R8kicT/nx4g7il724njay/SLSrt5YGA8orZW0egfX6/A0
         9fICFWEJmrQ25SAaJVkOUSnqq0mw95hMS4n3Bseka580qUeE2scWreES37FTBDfG1A5Z
         AhqgLRPfyiHoSfCnUGaqwjU2EoD1Ndrzl+krU/EGYqFs2q+/Q0YgQT0MtCFcYKWYfNBk
         DfxWkTluDi05QFRM+bC/VzHiTHYhja90h6IwS7B9sg5uy54EkvtB8UitjRE1g1pMtDzk
         U3aQ==
X-Forwarded-Encrypted: i=1; AL+hErHP87ZJur47xs09FNlt/iNkc1rbw1HM1OI/KMFAHqCWAwDSnqSqdcRkZMnb5LogAkjPMdpeFSPBOzZa2x7P@vger.kernel.org
X-Gm-Message-State: AB4q+uFoyaQfSZ2U5DUHENY4R5gl5SUY5JqOHpp1QuCZXHQx1IE1nPuU
	oKZldkODHzlFRG+5mArghsBPjmUyvXC5qVkkPykdyul1FUUh3qC3nW/1XVpmCrJH6KHeTU1jpaI
	tbfrxNekRM+s94RFD2F3V1iVT1RhvdSvIFfDs4/Uid9PRXpTeoF338XcL9wwm6Svtr0AU+8Vi+E
	ZsxVwjtjf/nquvQAeSbueCdOWUJsG2kQ6/2flazQh1HfA=
X-Gm-Gg: AZFdTZdY9pZdHlAZn1fl9tQg8e3JAGBDf9PScfNNYhJq6+PwDKhBXF9vdKFMvJdplKy
	Q447KTFwUTLVlavWoh4iDBn7chJGFr0IYmfyVJHKboPlk5zlVbUIfuNpNXOe056VD4Sw0inp3AP
	TnS836yZWeqI5dndxAPOQcxNVIpZCtJPjRwfBDWBMAY1FdxrPacWbChzzqZg==
X-Received: by 2002:a05:6102:510a:b0:7db:320c:8f2c with SMTP id ada2fe7eead31-7db48f84f0amr568775137.22.1796791451801;
        Tue, 08 Dec 2026 20:44:11 -0800 (PST)
X-Received: by 2002:a05:6102:510a:b0:7db:320c:8f2c with SMTP id
 ada2fe7eead31-7db48f84f0amr568771137.22.1796791451221; Tue, 08 Dec 2026
 20:44:11 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-gcc_i2c_tsc_support-v3-0-e631872e670b@oss.qualcomm.com> <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
In-Reply-To: <axgScXNuHBDHOYZB@QCOM-aGQu4IUr3Y>
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:14:00 +0530
X-Gm-Features: Aa3M54qKGkddHKoA1cSQ9Ppw6f9qU53pQfa1A5MNYur-HOv2xXY4DTAc8k5PC4A
Message-ID: <CAHUvh4=UKpw0eHvZb8U2tMnMEf7h+DLtuM8Z_Hkw-=PV7tdHbQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] clk: qcom: Add I2C and TSC clock support for Nord
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX6GdaapqNH0um
 vigNI8La8H88Vwj2a58pmL+9wUiRae3zDGTuFl9xwZJS6CWozw2PAzbb65lh/sieUx05tRG3iZg
 gd2OZ14QEb2Wz0vY+/7Y6jmZv5varII=
X-Proofpoint-ORIG-GUID: Y6aTVFoWBA9libHxXuxZ2rOrIGQfqBfY
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18dc9c cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=5ZebUmFtJCjpFmnQ-YMA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX9afnkDDMnGGz
 TbEoeAyOUcsiF0AATgIbrPXj3zshZdKeOAnhFlI20ECeKaj9IYFKvCmugyvCG1BwtVWZ9YDfLkx
 VzIlglyCjUiJDgqKTtqfHTPZT8KarVOmOGlAjTIO0jSt4sZcHifXGCZfYsKtqRqmuBdxGbgEQMJ
 6qIVo5za+t56xiC2181jYhZfhxsL6o2Q7/D5ji/UxoLB7JjmI5MfU0bzNTNNmSsBecYEEMyYTdN
 2ysWNlRbZyotir6upTHZXqBD1a3v6iQuqWl5dgwMSsEbtWlSr5T3q94n7luBdBySDgkHTv5lrej
 DIlts2RqY6QqE91LqxZYDeT7JoVschCtZyR3NzvFVtwpf16Wp8DIMV8cSL3LhDLLvLdl++HdM2Y
 EuG6+LNmVM5iAlmM5uYU7f6Lzn0Tw9KM5X/b4S6V/tTndeqRR6+p/ZwmjfDkyG+gkMqqGkfFVmt
 EdWsvVVpKhF7ZM6rJOw==
X-Proofpoint-GUID: Y6aTVFoWBA9libHxXuxZ2rOrIGQfqBfY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090015

Are you trying with the latest build combinations? The policy is
updated on the latest builds, so please give it a try.

On Tue, Dec 8, 2026 at 7:51=E2=80=AFPM Shawn Guo <shengchao.guo@oss.qualcom=
m.com> wrote:
>
> On Fri, Nov 20, 2026 at 04:14:19PM +0530, Taniya Das wrote:
> > The Nord SE GCC provides clocks and reset controls for its I2C slave an=
d
> > TSC subsystem. The clock IDs for those resources are not currently
> > exported, preventing device-tree consumers from referencing them.
> >
> > Add the binding IDs, then describe the I2C slave and TSC clocks, resets=
,
> > and TSC parent PLL in the Nord SE GCC driver.
> >
> > Changes in v3:
> > - Collect review tags; no functional changes. Picked up the Reviewed-by
> >   from Abel Vesa and Jagadeesh Kona on the driver patch, and the Acked-=
by
> >   from Krzysztof Kozlowski on the dt-bindings patch.
> > - Link to v2: https://lore.kernel.org/r/20261119-gcc_i2c_tsc_support-v2=
-0-dcb91a0b0013@oss.qualcomm.com
> >
> > Changes in v2:
> > - Drop the se_gcc_cnoc_i2c_slave_clk_src and se_gcc_i2c_slave_xo_clk_sr=
c
> >   RCGs; the se_gcc_i2c_slave_ahb_clk and se_gcc_i2c_slave_xo_clk branch=
es
> >   are now leaf clocks with no RCG parent.
> > - Drop the corresponding SE_GCC_CNOC_I2C_SLAVE_CLK_SRC and
> >   SE_GCC_I2C_SLAVE_XO_CLK_SRC binding IDs and renumber the remaining ID=
s.
> > - Link to v1: https://lore.kernel.org/r/20261107-gcc_i2c_tsc_support-v1=
-0-433d02972d7e@oss.qualcomm.com
> >
> > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > ---
> > Taniya Das (2):
> >       dt-bindings: clock: qcom: Add I2C and TSC clocks for Nord
> >       clk: qcom: segcc-nord: Add I2C and TSC clock support
>
> This change landed on linux-next as commit 2c2061b3ca5e, and seems cause
> a boot regression on Nord with QLI boot stack.
>
> [    2.312778] Internal error: synchronous external abort: 00000000960000=
10 [#1]  SMP
> [    2.320560] Modules linked in:
> [    2.323729] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Tainted: G   M       =
         7.4.0-rc6-next-20261207 #481 PREEMPT(full)
> [    2.335066] Tainted: [M]=3DMACHINE_CHECK
> [    2.338929] Hardware name: Qualcomm Technologies, Inc. SA8797P Ride (D=
T)
> [    2.345817] pstate: 214000c5 (nzCv daIF +PAN -UAO -TCO +DIT -SSBS BTYP=
E=3D--)
> [    2.352971] pc : regmap_mmio_read32le+0xc/0x24
> [    2.357560] lr : regmap_mmio_read+0x44/0x70
> [    2.361872] sp : ffff8000800ab9a0
> [    2.365294] x29: ffff8000800ab9a0 x28: 0000000000000000 x27: ffff00088=
6678fa0
> [    2.372631] x26: 0000000000000000 x25: 0000000000000004 x24: ffff00088=
6072a00
> [    2.379964] x23: ffffacd026fe0058 x22: ffff000886e99800 x21: ffffacd02=
7ff759c
> [    2.387299] x20: 000000000002a014 x19: ffff000881d6d8c0 x18: 000000000=
0000000
> [    2.394633] x17: ffffacd0281cb798 x16: ffffacd0281cb808 x15: 000000000=
0000001
> [    2.401968] x14: 0000000000000006 x13: 0000000000000002 x12: 000000000=
0000000
> [    2.409302] x11: ffff53bf861c2000 x10: 0000000000000228 x9 : 000000000=
000003b
> [    2.416636] x8 : 0101010101010101 x7 : 7f7f7f7f7f7f7f7f x6 : 000000000=
0000011
> [    2.423969] x5 : ffffacd0267b2ca8 x4 : 000000000002a014 x3 : 000000000=
002a014
> [    2.431304] x2 : ffffacd0267b33bc x1 : 000000000002a014 x0 : ffff80008=
1c2a014
> [    2.438640] Call trace:
> [    2.441165]  regmap_mmio_read32le+0xc/0x24 (P)
> [    2.445745]  _regmap_bus_reg_read+0x70/0xb0
> [    2.450056]  _regmap_read+0x60/0xd8
> [    2.453659]  regmap_read+0x4c/0x78
> [    2.457170]  clk_rcg2_shared_disable+0x2c/0x84
> [    2.461755]  clk_rcg2_shared_init+0x10/0x20
> [    2.466068]  __clk_register+0x1c0/0x970
> [    2.470033]  devm_clk_hw_register+0x5c/0xd4
> [    2.474344]  devm_clk_register_regmap+0x44/0x84
> [    2.479015]  qcom_cc_really_probe+0x448/0x628
> [    2.483502]  qcom_cc_probe+0x5c/0x80
> [    2.487187]  se_gcc_nord_probe+0x18/0x24
> [    2.491229]  platform_probe+0x5c/0x9c
> [    2.495009]  really_probe+0xbc/0x29c
> [    2.498694]  __driver_probe_device+0x16c/0x19c
> [    2.503272]  driver_probe_device+0x3c/0x114
> [    2.507586]  __driver_attach+0x94/0x19c
> [    2.511534]  bus_for_each_dev+0x7c/0xdc
> [    2.515481]  driver_attach+0x24/0x30
> [    2.519164]  bus_add_driver+0x168/0x204
> [    2.523112]  driver_register+0x5c/0x124
> [    2.527060]  __platform_driver_register+0x28/0x34
> [    2.531903]  se_gcc_nord_driver_init+0x24/0x30
> [    2.536488]  do_one_initcall+0x58/0x180
> [    2.540438]  kernel_init_freeable+0x218/0x300
> [    2.544927]  kernel_init+0x2c/0x1e8
> [    2.548537]  ret_from_fork+0x10/0x20
> [    2.552221] Code: d65f03c0 f9400000 8b214000 d503201f (b9400000)
> [    2.558495] ---[ end trace 0000000000000000 ]---
>
> Shawn
