Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043359;
	b=gqWut+ysxNdnIa+QdDthm1/FTCZt3JXP2hqi6e1grzT0dRs+1M4KAjNnWQdKcIruVBuM
	 nwYAmmmfTY3AkHwOpNWDftniVPi9X+rXRILLZNjnG7muU/w512idEm/Tkleo+5Y26Dmep
	 gFiZYeUuFk5V/kajGMO/sTmwuTNL+yqQnJaPFVTb52uFunkGn4NPY3VOMxXOmNHSGxRH8
	 CtdafW7LcVuc2REf0wQBtViSK+xqLZnhyLqpq+nmjhW696PvNRNqGp0hREDydvWVYYD1H
	 tO+15YaAx12vbw0q8sq+zFyg/tSW0FoRkUkaGS6t+N8zvHvK9nCnNJ8u5ZHrkGG4tYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
	b=lV71heBfHTKhvVv5j6wPXcmtbJ66GbfJVeGE+/Ic/Ra+dpFM/VAs177oU8NXN7PJaajU
	 bcJhi+or2ln3KR0QZQP7hS9e1klQ3rnLzx3KJXcOxT+1rncTzSNQ4YErAljffJKyGvUSA
	 4HXHhnCxbhz4R1fwrV6wZJK2Nb17k3TJGWMLiq7N5BpIbG6HAIXwMZxb9pbm8pU4fZGGd
	 g9NWyCYipnvr84migsUWejadJ4oagblhiqZrwUFLfzepB1AVprCoivMF5QlhhOJj9N5Sy
	 jiMrv6z4eueFG6bJjwMoizvVeeyakoq1vws+RPxEQGA0LoRkdGGe6lzxZOHwq26D00w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T47pLrGc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dd2RYbQb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C77606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T47pLrGc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dd2RYbQb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3hlx1431378
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=; b=T47pLrGcpHvEJzCa
	I9NRoFjtvhvFSYAGSnebfwhyYTj2ARk2GxYWmWLCNRClDmOQv9UMDLIMQgpjtuC3
	SG4uag++vrNK3ejIqvk+/yRKLUYUgt5Izym6Qp1X8lpJnTP6WzC3sk15uJfXk1LU
	AcvGbmqLlp7BJqSMRwFZoRPS0/k71gXhstPJh29Evz7PEoEKiZMJqhn/HnrFcXmX
	1NQHwdoopZG3WzHmBzfJBx9p6O6c74jNnij6yX9TRAabvihapzsHuWTiDpKTVRHn
	r3Kq9AQO5ecwjcZBvdZm66zd7SyiUs2Yy1OwBIlsFp4T9HRCMB0MLDWOzT4lJ7NU
	XohPoQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drmje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:55:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55db3f05536so82360351cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:55:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043357; cv=none;
        d=google.com; s=arc-20260327;
        b=XGn4sZz1DcrTufwQhbxM+2yUtcxCQBi1OqBHQGoKxT+gez4L9v+oJRnwWVLIRKOIJY
         3X1j3CXRzyuijMvAt7dcyzFNkuLyTHhzG275ec+SBwSpM/gxvNa7JjwOhbLJ1jWekO3J
         8P7AIssVPHv0EUDgFxsyoDJuDSXv3VPMr7XV0XHpJcRJgb2cE9OEmlTpiOQRHhQc3Act
         nTLjgdp3IsC3S2F0IZAncLHrmQzdiZCfiT0mu+ECwmc+XWsqWL4dtV712sKqES4parAR
         c9/7T8Ll7dJtK0BmAPp/mI66fDRKCDsruARvNuiGPCp3YOseD45orwHiYDc9dDQ04IXl
         HCpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        fh=zAGgSmFpHRg47TwZbEoz9nLhzh/iZoWmbkAm77aNdHs=;
        b=X0sVKbhTFiQbMUmOr2j9zcCj68yqUupPbaelSnIwm+gjYDL1eQli3niCCqUDZbjY/Q
         E8dHaeRM/mvhMIpphA6adkYn1sUuYmh93s6+vtLQ8yDHf4kRREmmfav6thmV9dtiJPx1
         WBlICPurjCHZWe4cZ4pCA2/LWheDfxWpiSE5JBFzwu6tNYkxRacYetrchJ/R2yu1WucT
         JGtEnD1FTlQeBCOGAgWh3iaNBSoWRM8sgzl3vO71phQnuPp4i50dyi+ApVfdknG6uZmP
         eWkCXI0k2GlaPBWu1HXLdoaJnbWzsjSVVQWlr0ahoYRKzWG1HJYXqkFBXZUNSjEaRyFo
         Iimg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043357; x=1796648157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        b=dd2RYbQbg9uzcRvkGJcqEM5tkXXoJr07gWS13HR0RUysjniTM5TMRcSsz774bzlRb/
         N7Eo+YIQt8l/VZ/j2I6aiJ4CAGOpVjEkGvOLxWLtXO7fDvvvL+fWskKyJGNSSq5m452O
         UhKXbvdwCJvpCg9sEEfH/MEECthXlCuX3nTsOuOYQnNxPAT6Y/LEv0raC8B/cujRfZVu
         IvUYI6mhSJdadGAx1f23dnm7FnDT1ol4U1wmQznSRtZQogljFB2DByR/cvC93NM9/npb
         Asd0yzH2pwgsCP+MHm5HZPr4pehAyKZM+GJkTYN/3zz/2kS5A5W0o3qTgi1pc58Hd/iT
         9Zrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043357; x=1796648157;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lj0mwPjSWYxxb8TrgxMFpiJGwCGpJK3AQ4yJj3U8Vew=;
        b=Hzwldh0fIs979ZMFv8MVzRJRUn1AYG827bFod4Yw8A53eGxGkv1mWCCAm4vZoFyz+F
         EGDa66P0xauK1YRn/sDI5iIv13zElUg2Ja4xrNKvtqnCvRxL7pmHtJPgxxwAmYvNLjKv
         3q5YWK3nrepLWfPhiSYijWD/jRe0kpipGEc3ONby9+vO3wOP2crFc+z8DnXM8IYKTJw4
         BrDDYXnpZkaDUkOIoP4zB8xIis27At0JuC2KiNOIxHpB/4C40ZA3ycpOpHNyUJYCUcz9
         /YThRRM5VQo1EphKhvX061dZsKfIHk5aLjiGhfydGVoUQUoebfgUmMLLUmDdfUh60Rep
         btog==
X-Forwarded-Encrypted: i=1; AL+hErEAyqAAaBpmqaVyz/y0o/XbUBXKMdQeCAeMEhldzUpsBGO0PsNmXSfArEhSM5zgFCap7ynGf8IgYLH1jZOH@vger.kernel.org
X-Gm-Message-State: APuU4Z+sxbfJqIhDjepHg+lhC5QNMpxlgPulAqbEZX0/+v/fLkOcSyhp
	x//fCnSYQRtrZoZujrWrlhk7Qin/wR67ax3w8qX5dlGfg+DgCnqqlMk2Z1dQpaIWZAKrocd66EQ
	L8vG+oNwMMBlp7AmGki3CVi8iO0/Jnom8kAjt/sbEVGijeOTVdMI0Y6MncFG5Ur+IGhoCLHnejI
	7DCiNEj9ILSH7r8E56VBDw6RHFqwZLeC6CCrt8SbPSHyY=
X-Gm-Gg: AZFdTZdqRkBZlQsOS9HC6u+trZadwLnSc/pv9LxDO+VM5DyICBYyYH3SbGKI5JruQw3
	IK6G0JybMocov7wEhVFirWT7VBQMYg95qqWVMYSy2TGwjSMj8witWcnhrYUvJaAad46LkWC0tYt
	lvFosS5Sq3BMFxBWEiRHqP2E/PiP/SKwOBUTqCDRfQZVhwbL5k4PwnYJHWNrE829ah5ALAIgWr0
	4OpbMoZ3E18H3AoPPaDoMc6Eui0boGj9rIGmxfcGbdYX2EH+OtopMyhUQ/N7MnpTFhrqr7lEuku
X-Received: by 2002:a05:622a:308:b0:55b:f621:e7cb with SMTP id d75a77b69052e-55d76a6e9eemr663798131cf.21.1796043357146;
        Mon, 30 Nov 2026 04:55:57 -0800 (PST)
X-Received: by 2002:a05:622a:308:b0:55b:f621:e7cb with SMTP id
 d75a77b69052e-55d76a6e9eemr663797581cf.21.1796043356593; Mon, 30 Nov 2026
 04:55:56 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-1-45d80c6d6548@oss.qualcomm.com> <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
In-Reply-To: <57807191-484e-4835-8c20-bd56c50c43e8@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:55:45 +0100
X-Gm-Features: Aa3M54pQs7oKF5TaFrzROlCiiJDq-COl0G3jkPRRzLc7ZvH3HP4hs8f2ovSza1w
Message-ID: <CAFEp6-3BKAg0241JfAw0GPMJvMQ1_9dMBYxXgcHc288VVDgpdQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: eIlu-15MEhkEW0AgY3App5BNem8WxAw_
X-Proofpoint-GUID: eIlu-15MEhkEW0AgY3App5BNem8WxAw_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX1fOF3jh/b5Sk
 CLgFmWeCLMFntO62+guue7+CrEh9vl9a3NSNcec7Cf09S5aHP3U82KVhqHy3G6QPkbWDhnN3qLJ
 5WzLWkBtKy4kHn21Md+M5j+I1pYVrPX5tjomIkvcUewa/Qw75jf/158MQUEPck5zhIYS2JSnRTO
 FCtaUbB7O+6qSmqR/jndsYwOd3xLHJbKt2lCJBWvtBBxurAzdi7M/WCkKdyCGi+oMLm2Kxif++Q
 bBwQjEpid3z/NxUCosdVQn2gEF6TUZRKBxj1OSiyCUwQjQWychkccYktCLsbQNaKbU1nQ+fNKId
 w8/+1dmgJ2f1W/9JUD5ghPcUMwyipGAkLSvTmjOxOU5Qdk9Y9H2mopVzDZg/wChK7w3SPbBOPim
 vRTnavrIQ+8QjJB07V8rpF0pYmPtjK0FpDEUt4DOy83E962Hnb86Myw5oeKS8MGyMCMZkRfK4mq
 aPOawbCkY0+MX5XN89g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX3OVT+eDE3D1J
 3dA0gci2D1BLDCW8Jtdf6VbSXKHi024AA5FfE5M6dNUWkjn2TQEzdgEB3lYurbh00uTMql9dODV
 0TGlZcRnkwFf99mR/y1TJcTQMxwV164=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d725e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=UD6jFWV5_MqAamJTNaQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300051

On Mon, Nov 30, 2026 at 1:41=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 1:32 PM, Loic Poulain wrote:
> > __device_release_driver() drops the runtime PM reference it holds for t=
he
> > device before calling into the driver's remove() callback, so by the ti=
me
> > cci_remove() runs the controller may already be runtime suspended with
> > the CCI clocks gated. cci_halt() then does an unclocked write to
> > CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> >
> > Resume the device for the teardown and drop the reference once it is
> > done, skipping the halt altogether if the device cannot be resumed.
> >
> > Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d59=
9a71b9c60f678c2a6 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev=
)
> >  static void cci_remove(struct platform_device *pdev)
> >  {
> >       struct cci *cci =3D platform_get_drvdata(pdev);
> > -     int i;
> > +     int i, ret;
> > +
> > +     /* Ensure the device is clocked before issuing the halt requests =
*/
> > +     ret =3D pm_runtime_get_sync(cci->dev);
>
> You may want to call resume_and_get() instead to make sure the
> device is accessible and bail out if it can't be. If you want to

Yes, that would work too, but here we only want to skip the halt
sequence, we still need to unregister the logical I2C adapters and
complete the rest of the teardown.

With resume_and_get we still end up carrying a condition through the
function and handling it again for the corresponding put, so this does
not simplify the code in that case.

> be hyper-modern, there's even cleanup.h macros for runpm now

Will take a look, thanks. Though since this is a fixes patch, that may
complicate stable backporting.

>
> Konrad
> >
> >       for (i =3D 0; i < cci->data->num_masters; i++) {
> >               if (cci->master[i].cci) {
> >                       i2c_del_adapter(&cci->master[i].adap);
> > -                     cci_halt(cci, i);
> > +                     if (ret >=3D 0)
> > +                             cci_halt(cci, i);
> >               }
> >       }
> > +
> > +     pm_runtime_put_sync(cci->dev);
> >  }
> >
> >  static const struct cci_data cci_v1_data =3D {
> >
